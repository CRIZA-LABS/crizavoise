import 'dart:ffi';
import 'dart:io';

import 'package:sqlite3/open.dart';

/// Finds the system SQLite on Linux. The sqlite3 package opens only "libsqlite3.so", which a normal Ubuntu has
/// only with the developer package (libsqlite3-dev); the runtime ships "libsqlite3.so.0". The Ubuntu 24 .deb and
/// the AppImage bundle the library, but the Ubuntu 22 .deb did not, so the database could not open there.
///
/// Top-level so sqflite can also run it inside its background isolate (`createDatabaseFactoryFfi(ffiInit:)`).
void crizaSqliteInit() {
  if (Platform.isLinux) open.overrideFor(OperatingSystem.linux, _openLinuxSqlite);
}

DynamicLibrary _openLinuxSqlite() {
  for (final name in const ['libsqlite3.so', 'libsqlite3.so.0']) {
    try {
      return DynamicLibrary.open(name);
    } on ArgumentError {
      // try the next name
    }
  }
  return DynamicLibrary.open('libsqlite3.so'); // throws with the usual message
}
