import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart' as hash;
import 'package:http/http.dart' as http;

/// Google sign-in for a desktop app (browser + a one-time local address, with PKCE) and the few Google Drive calls the
/// online backup needs. Scope drive.file: the app can only see and change files it created itself.
class GoogleDriveConfig {
  final String clientId, clientSecret; // a "Desktop app" OAuth client; its secret is not confidential by Google's design
  final String authUrl, tokenUrl, apiUrl, uploadUrl;
  const GoogleDriveConfig({
    required this.clientId,
    required this.clientSecret,
    this.authUrl = 'https://accounts.google.com/o/oauth2/v2/auth',
    this.tokenUrl = 'https://oauth2.googleapis.com/token',
    this.apiUrl = 'https://www.googleapis.com/drive/v3',
    this.uploadUrl = 'https://www.googleapis.com/upload/drive/v3',
  });
  static const scope = 'https://www.googleapis.com/auth/drive.file';
}

class DriveException implements Exception {
  final String code; // signed_out, cancelled, offline, failed
  final int? status;
  DriveException(this.code, [this.status]);
  @override
  String toString() => 'DriveException($code${status == null ? '' : ', $status'})';
}

class DriveFile {
  final String id, name;
  final int size;
  final DateTime created;
  final Map<String, String> props;
  DriveFile(this.id, this.name, this.size, this.created, this.props);
  static DriveFile fromJson(Map<String, dynamic> j) => DriveFile(
        j['id'] as String,
        j['name'] as String? ?? '',
        int.tryParse('${j['size'] ?? 0}') ?? 0,
        DateTime.tryParse(j['createdTime'] as String? ?? '')?.toLocal() ?? DateTime.fromMillisecondsSinceEpoch(0),
        ((j['appProperties'] as Map?) ?? const {}).map((k, v) => MapEntry('$k', '$v')),
      );
}

class GoogleDrive {
  GoogleDrive(this.config, {http.Client? client}) : _http = client ?? http.Client();
  final GoogleDriveConfig config;
  final http.Client _http;
  String? _access;
  DateTime _accessUntil = DateTime.fromMillisecondsSinceEpoch(0);

  /// Signs in through the browser and returns the refresh token to keep. [openBrowser] opens the URL (url_launcher in
  /// the app; tests answer it themselves).
  Future<String> signIn(Future<void> Function(Uri url) openBrowser, {Duration timeout = const Duration(minutes: 5)}) async {
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    final redirect = 'http://127.0.0.1:${server.port}';
    final verifier = _random(48);
    final challenge = base64Url.encode(hash.sha256.convert(ascii.encode(verifier)).bytes).replaceAll('=', '');
    final state = _random(16);
    final url = Uri.parse(config.authUrl).replace(queryParameters: {
      'client_id': config.clientId,
      'redirect_uri': redirect,
      'response_type': 'code',
      'scope': GoogleDriveConfig.scope,
      'code_challenge': challenge,
      'code_challenge_method': 'S256',
      'access_type': 'offline',
      'prompt': 'consent',
      'state': state,
    });
    try {
      final waiting = server.first.timeout(timeout);
      // Not awaited before the reply: the browser call may only finish after Google has sent the code back here.
      final opening = openBrowser(url).catchError((Object _) {});
      final req = await waiting;
      final q = req.uri.queryParameters;
      req.response
        ..statusCode = 200
        ..headers.contentType = ContentType.html
        ..write('<html><body style="font-family:sans-serif;padding:3rem">'
            '<h2>${q['code'] != null ? 'CrizaVoise is connected to Google Drive.' : 'Not connected.'}</h2>'
            '<p>You can close this tab and go back to CrizaVoise.</p></body></html>');
      await req.response.close();
      await opening;
      if (q['state'] != state || q['code'] == null) throw DriveException('cancelled');
      final res = await _http.post(Uri.parse(config.tokenUrl), body: {
        'code': q['code']!,
        'client_id': config.clientId,
        'client_secret': config.clientSecret,
        'redirect_uri': redirect,
        'grant_type': 'authorization_code',
        'code_verifier': verifier,
      });
      final j = _json(res);
      final refresh = j['refresh_token'] as String?;
      if (refresh == null) throw DriveException('failed', res.statusCode);
      _setAccess(j);
      return refresh;
    } on TimeoutException {
      throw DriveException('cancelled');
    } finally {
      await server.close(force: true);
    }
  }

  String? refreshToken;

  Future<Map<String, String>> _auth() async {
    if (_access == null || DateTime.now().isAfter(_accessUntil)) {
      final rt = refreshToken;
      if (rt == null) throw DriveException('signed_out');
      final http.Response res;
      try {
        res = await _http.post(Uri.parse(config.tokenUrl), body: {
          'refresh_token': rt,
          'client_id': config.clientId,
          'client_secret': config.clientSecret,
          'grant_type': 'refresh_token',
        }).timeout(const Duration(seconds: 30));
      } on SocketException {
        throw DriveException('offline');
      } on TimeoutException {
        throw DriveException('offline');
      }
      // invalid_grant: the person removed CrizaVoise's access in their Google account.
      if (res.statusCode == 400 || res.statusCode == 401) throw DriveException('signed_out', res.statusCode);
      _setAccess(_json(res));
    }
    return {'Authorization': 'Bearer $_access'};
  }

  void _setAccess(Map<String, dynamic> j) {
    _access = j['access_token'] as String?;
    _accessUntil = DateTime.now().add(Duration(seconds: ((j['expires_in'] as num?)?.toInt() ?? 3600) - 120));
  }

  /// The id of the backup folder: [knownId] if it still exists, else a new folder.
  Future<String> ensureFolder(String name, {String? knownId}) async {
    if (knownId != null) {
      final res = await _send('GET', '${config.apiUrl}/files/$knownId', query: {'fields': 'id,trashed'});
      if (res.statusCode == 200 && _json(res)['trashed'] != true) return knownId;
    }
    final res = await _send('POST', '${config.apiUrl}/files',
        query: {'fields': 'id'}, json: {'name': name, 'mimeType': 'application/vnd.google-apps.folder'});
    return _ok(res)['id'] as String;
  }

  /// Uploads [bytes] as [name] into [folderId] (resumable upload: also fine for large files).
  Future<DriveFile> upload(String folderId, String name, List<int> bytes, Map<String, String> props) async {
    final start = await _send('POST', '${config.uploadUrl}/files',
        query: {'uploadType': 'resumable', 'fields': 'id,name,size,createdTime,appProperties'},
        json: {'name': name, 'parents': [folderId], 'appProperties': props, 'mimeType': 'application/octet-stream'},
        headers: {'X-Upload-Content-Type': 'application/octet-stream', 'X-Upload-Content-Length': '${bytes.length}'});
    if (start.statusCode != 200) throw DriveException('failed', start.statusCode);
    final location = start.headers['location'];
    if (location == null) throw DriveException('failed');
    final res = await _send('PUT', location, body: bytes, headers: {'Content-Type': 'application/octet-stream'});
    return DriveFile.fromJson(_ok(res));
  }

  /// Files in [folderId], newest first.
  Future<List<DriveFile>> list(String folderId) async {
    final res = await _send('GET', '${config.apiUrl}/files', query: {
      'q': "'$folderId' in parents and trashed = false",
      'fields': 'files(id,name,size,createdTime,appProperties)',
      'orderBy': 'createdTime desc',
      'pageSize': '200',
    });
    return [for (final f in (_ok(res)['files'] as List? ?? const [])) DriveFile.fromJson(f as Map<String, dynamic>)];
  }

  Future<List<int>> download(String fileId) async {
    final res = await _send('GET', '${config.apiUrl}/files/$fileId', query: {'alt': 'media'});
    if (res.statusCode != 200) throw DriveException('failed', res.statusCode);
    return res.bodyBytes;
  }

  Future<void> delete(String fileId) async {
    final res = await _send('DELETE', '${config.apiUrl}/files/$fileId');
    if (res.statusCode != 204 && res.statusCode != 200 && res.statusCode != 404) throw DriveException('failed', res.statusCode);
  }

  Future<http.Response> _send(String method, String url,
      {Map<String, String>? query, Object? json, List<int>? body, Map<String, String> headers = const {}}) async {
    final uri = Uri.parse(url).replace(queryParameters: {...Uri.parse(url).queryParameters, ...?query});
    final req = http.Request(method, uri)..headers.addAll({...await _auth(), ...headers});
    if (json != null) {
      req.headers['Content-Type'] = 'application/json; charset=UTF-8';
      req.body = jsonEncode(json);
    } else if (body != null) {
      req.bodyBytes = body;
    }
    try {
      return await http.Response.fromStream(await _http.send(req).timeout(const Duration(minutes: 5)));
    } on SocketException {
      throw DriveException('offline');
    } on TimeoutException {
      throw DriveException('offline');
    }
  }

  static Map<String, dynamic> _json(http.Response r) {
    try {
      return jsonDecode(r.body) as Map<String, dynamic>;
    } catch (_) {
      return {};
    }
  }

  static Map<String, dynamic> _ok(http.Response r) {
    if (r.statusCode == 401) throw DriveException('signed_out', 401);
    if (r.statusCode < 200 || r.statusCode > 299) throw DriveException('failed', r.statusCode);
    return _json(r);
  }

  static String _random(int n) {
    final rnd = Random.secure();
    return base64Url.encode(List<int>.generate(n, (_) => rnd.nextInt(256))).replaceAll('=', '');
  }
}
