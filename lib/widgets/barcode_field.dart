import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:crizavoise/database/product_service.dart';
import 'package:crizavoise/l10n/app_localizations.dart';

/// The product's barcode (EAN-13, UPC, Code 128 ...): scan it into the box with a USB or Bluetooth scanner, or
/// type the number printed on the pack. Billing finds the product when the same code is scanned there.
class BarcodeField extends StatelessWidget {
  final TextEditingController controller;
  final bool readOnly;
  final String? errorText;

  const BarcodeField({super.key, required this.controller, this.readOnly = false, this.errorText});

  static const maxLength = 48;

  /// Localised error if another product already has [code], else null.
  static Future<String?> uniqueError(BuildContext context, String code, {String? excludeProductId}) async {
    final l10n = AppLocalizations.of(context)!;
    return await ProductQuickCode.barcodeTaken(code, excludeProductId: excludeProductId) ? l10n.productBarcodeTaken : null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      maxLength: maxLength,
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9.\-+/ $%]'))],
      // A scanner ends with Enter: move on instead of submitting the form.
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: l10n.productBarcodeLabel,
        helperText: l10n.productBarcodeHelper,
        helperMaxLines: 2,
        errorText: errorText,
        prefixIcon: const Icon(Icons.qr_code_scanner_rounded),
        counterText: '',
      ),
    );
  }
}
