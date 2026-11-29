import 'package:flutter/foundation.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import 'package:crizavoise/common/app_config.dart';
import 'package:crizavoise/common/common.dart';
import 'package:crizavoise/common/constants.dart';
import 'package:crizavoise/models/company_info.dart';
import 'package:crizavoise/models/customer_field_settings.dart';
import 'package:crizavoise/models/invoice.dart';
import 'package:crizavoise/services/pdf/pdf_brand.dart';
import 'package:crizavoise/utils/formatters.dart';
import 'pdf_widgets.dart';

/// "Criza": the CrizaVoise house style. A quiet letterhead (name large, contact
/// details in one grey line), the document title ending in the Criza red dot,
/// an "amount due" card, a light table (hairline rows, numbers right-aligned)
/// and a footer that carries the thank-you note. White paper, ink text, one
/// accent colour (the business's theme colour, else Stamp red). A4 only.
pw.MultiPage buildCrizaTemplate(
  Invoice invoice,
  CompanyInfo? company,
  String currencySymbol,
  String invoicePrefix, {
  String? upiId,
  bool showUpiQr = false,
  bool showGst = true,
  bool showSlNo = true,
  bool showQuantity = true,
  bool showDiscount = true,
  bool showTypeTag = true,
  bool showAliasName = false,
  bool showDescription = false,
  bool descriptionNewLine = false,
  BusinessType businessType = BusinessType.both,
  BankAccount? bankAccount,
  String datePattern = 'dd/MM/yyyy',
  LogoPosition logoPosition = LogoPosition.left,
  double logoSizePx = 90,
  Uint8List? logoBytes,
  String thankYouNote = '',
  bool showFooterBranding = true,
  PdfColor? themeColor,
  Uint8List? signatureBytes,
  String signaturePosition = 'left',
  double signatureSizePx = 50,
  double previousBalanceDue = 0.0,
  PdfPageFormat pageFormat = PdfPageFormat.a4,
  Map<String, bool> metadataColumns = const {},
  double fontSizeScale = 1.0,
  double companyNameScale = 1.0,
  double docTitleScale = 1.0,
  double tableHeaderScale = 1.0,
  double tableItemsScale = 1.0,
  double totalsScale = 1.0,
  pw.ThemeData? pdfTheme,
  Uint8List? watermarkBytes,
  double watermarkOpacity = 0.12,
  bool watermarkFullPage = false,
  bool showCgstSgst = false,
  bool showIgst = false,
  bool showTaxColumn = true,
  bool showRoundOff = false,
  bool showLeadingZeros = true,
  bool showPhone = true,
  bool showEmail = true,
  bool showCompanyName = true,
  bool showPan = true,
  bool showFssai = true,
  bool showWebsite = true,
  bool showAddress = true,
  bool showLogo = true,
  bool showCustomerBusinessName = true,
  bool showCustomerAddress = true,
  bool showCustomerPhone = true,
  bool showCustomerEmail = true,
  bool showCustomerGstin = true,
  CustomerFieldSettings customerFields = const CustomerFieldSettings(),
  bool showTimeInPdf = true,
  String pdfTimeFormat = '24',
}) {
  final s = fontSizeScale;
  const ink = CvPdfColors.ink;
  const muted = CvPdfColors.inkGrey;
  const hairline = PdfColor.fromInt(0xFFDCDDE0);
  const soft = PdfColor.fromInt(0xFFF6F6F7);
  final accent = themeColor ?? CvPdfColors.stamp;
  final logoImage = showLogo && logoBytes != null ? pw.MemoryImage(logoBytes) : null;
  final signatureImage = signatureBytes != null ? pw.MemoryImage(signatureBytes) : null;
  final fullPageWatermark = watermarkFullPage && watermarkBytes != null;

  final title = (invoice.invoiceTitle?.trim().isNotEmpty ?? false)
      ? invoice.invoiceTitle!.trim()
      : invoice.type;

  pw.Widget caps(String text, {PdfColor color = muted}) => pw.Text(
        text.toUpperCase(),
        style: pw.TextStyle(
            fontSize: 6.8 * s,
            fontWeight: pw.FontWeight.bold,
            letterSpacing: 0.9,
            color: color),
      );
  pw.Widget body(String text,
          {bool bold = false, PdfColor color = ink, double size = 8.4}) =>
      pw.Text(text,
          style: pw.TextStyle(
              fontSize: size * s,
              fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
              color: color,
              lineSpacing: 1.5));

  // ── Letterhead ────────────────────────────────────────────────────────────
  final country = company?.country;
  final contact = <String>[
    if (showPhone && (company?.phone ?? '').isNotEmpty) company!.phone,
    if (showEmail && (company?.email ?? '').isNotEmpty) company!.email,
    if (showWebsite && (company?.website ?? '').isNotEmpty) company!.website,
  ].join('   ·   ');
  final ids = <String>[
    if (showGst && (company?.gstin ?? '').isNotEmpty) '${taxLabel(country)} ${company!.gstin}',
    if (showPan && (company?.panNumber ?? '').isNotEmpty) '${panLabel(country)} ${company!.panNumber}',
    if (showFssai && (company?.fssaiCode ?? '').isNotEmpty && isIndiaCountry(country))
      'FSSAI ${company!.fssaiCode}',
  ].join('   ·   ');

  final number = invoice.pdfNumberText(invoicePrefix, showLeadingZeros: showLeadingZeros);
  final meta = <(String, String)>[
    if (number != null) ('No.', number),
    ('Date', formatPdfDateTime(invoice.date, datePattern,
        showTime: showTimeInPdf, timeFormat: pdfTimeFormat)),
    if (invoice.dueDate != null) ('Due', formatPdfDate(invoice.dueDate!, datePattern)),
  ];

  final logoSize = logoSizePx.clamp(36, 96).toDouble();
  // Square logos fill the box; wide ones keep their shape (up to 2x wide).
  pw.Widget logoBox(pw.MemoryImage image) => pw.Container(
        constraints: pw.BoxConstraints(maxWidth: logoSize * 2.0, maxHeight: logoSize),
        child: pw.Image(image, fit: pw.BoxFit.contain, height: logoSize),
      );
  final letterhead = pw.Row(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      if (logoImage != null && logoPosition != LogoPosition.right) ...[
        logoBox(logoImage),
        pw.SizedBox(width: 14),
      ],
      pw.Expanded(
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            if (showCompanyName && (company?.name ?? '').isNotEmpty)
              pw.Text(company!.name,
                  style: pw.TextStyle(
                      fontSize: 17 * companyNameScale,
                      fontWeight: pw.FontWeight.bold,
                      color: ink)),
            pw.SizedBox(height: 5),
            if (showAddress && (company?.address ?? '').isNotEmpty)
              body(company!.address, color: muted, size: 8),
            if (contact.isNotEmpty) body(contact, color: muted, size: 8),
            if (ids.isNotEmpty) ...[
              pw.SizedBox(height: 3),
              body(ids, color: ink, size: 7.6),
            ],
          ],
        ),
      ),
      pw.SizedBox(width: 18),
      pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.end,
        children: [
          if (logoImage != null && logoPosition == LogoPosition.right) ...[
            logoBox(logoImage),
            pw.SizedBox(height: 8),
          ],
          pw.Row(
            mainAxisSize: pw.MainAxisSize.min,
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(title,
                  style: pw.TextStyle(
                      fontSize: 21 * docTitleScale,
                      fontWeight: pw.FontWeight.bold,
                      color: ink)),
              // The Criza dot.
              pw.Container(
                width: 5.5 * docTitleScale,
                height: 5.5 * docTitleScale,
                margin: pw.EdgeInsets.only(left: 2, bottom: 3.5 * docTitleScale),
                decoration: pw.BoxDecoration(color: accent, shape: pw.BoxShape.circle),
              ),
            ],
          ),
          pw.SizedBox(height: 8),
          pw.Table(
            defaultColumnWidth: const pw.IntrinsicColumnWidth(),
            children: [
              for (final (label, value) in meta)
                pw.TableRow(children: [
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(right: 10, bottom: 2.5),
                    child: body(label, color: muted, size: 8),
                  ),
                  pw.Padding(
                    padding: const pw.EdgeInsets.only(bottom: 2.5),
                    child: pw.Align(
                        alignment: pw.Alignment.centerRight,
                        child: body(value, bold: label == 'No.', size: 8)),
                  ),
                ]),
            ],
          ),
        ],
      ),
    ],
  );

  // ── Parties and amount due ────────────────────────────────────────────────
  final c = invoice.customer;
  final billTo = pw.Column(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      caps('Billed to'),
      pw.SizedBox(height: 5),
      body(c.name, bold: true, size: 9.4),
      if (showCustomerBusinessName && c.businessName.isNotEmpty) body(c.businessName),
      if (showCustomerAddress && c.address.isNotEmpty) body(c.address, color: muted),
      if (showCustomerPhone && c.phone.isNotEmpty) body(c.phone, color: muted),
      if (showCustomerEmail && c.email.isNotEmpty) body(c.email, color: muted),
      if (showGst && showCustomerGstin && c.gstin.isNotEmpty)
        body('${taxLabel(country)} ${c.gstin}'),
      for (final line in customerExtraLines(c, customerFields, invoice.date, datePattern))
        body(line, color: muted),
    ],
  );
  final shipTo = showShipTo(c, customerFields)
      ? pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            caps('Ship to'),
            pw.SizedBox(height: 5),
            for (final (i, line) in shipToLines(c).indexed)
              body(line, bold: i == 0, size: i == 0 ? 9.4 : 8.4, color: i == 0 ? ink : muted),
          ],
        )
      : null;

  final isInvoice = invoice.type.toLowerCase().contains('invoice');
  final due = invoice.outstandingBalance + previousBalanceDue;
  final paid = isInvoice && invoice.total > 0 && due <= 0.005;
  final cardLabel = !isInvoice ? 'Total' : (paid ? 'Paid in full' : 'Amount due');
  final cardAmount = isInvoice && !paid ? due : invoice.total;
  final amountCard = pw.Container(
    width: 150,
    padding: const pw.EdgeInsets.fromLTRB(12, 10, 12, 11),
    decoration: pw.BoxDecoration(
      color: soft,
      // One-sided border: the pdf package allows no borderRadius with it.
      border: pw.Border(left: pw.BorderSide(color: accent, width: 2.5)),
    ),
    child: pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        caps(cardLabel, color: paid ? CvPdfColors.olive : muted),
        pw.SizedBox(height: 4),
        pw.Text('$currencySymbol ${AmountFormat.money(cardAmount)}',
            style: pw.TextStyle(
                fontSize: 15 * totalsScale, fontWeight: pw.FontWeight.bold, color: ink)),
        if (isInvoice && !paid && invoice.dueDate != null) ...[
          pw.SizedBox(height: 2),
          body('by ${formatPdfDate(invoice.dueDate!, datePattern)}', color: muted, size: 7.6),
        ],
      ],
    ),
  );

  // ── Custom fields (e.g. vehicle no., PO no.) as a quiet label/value grid ──
  final filled = invoice.customFields.where((f) => f.value.trim().isNotEmpty).toList();
  final customGrid = filled.isEmpty
      ? null
      : pw.Wrap(
          spacing: 28,
          runSpacing: 8,
          children: [
            for (final f in filled)
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [caps(f.label), pw.SizedBox(height: 2), body(f.value)],
              ),
          ],
        );

  final paymentRow = (signatureImage != null || (showUpiQr && upiId != null) || bankAccount != null)
      ? () {
          final bank = buildBankUpiRow(
            bankAccount: bankAccount,
            showUpiQr: showUpiQr,
            upiId: upiId,
            companyName: company?.name ?? '',
            amount: invoice.outstandingBalance,
            currencyCode: invoice.currencyCode,
            invoiceId: invoice.id,
            accentColor: ink,
            bankFontSize: 7.5 * s,
            sectionTitleFontSize: 7.5 * s,
            upiIdFontSize: 7 * s,
            upiAmountFontSize: 7 * s,
          );
          final sign = signatureImage != null
              ? buildSignatureWidget(signatureImage, signaturePosition,
                  imageHeight: signatureSizePx, labelFontSize: 8.5 * s)
              : pw.SizedBox();
          return pw.Row(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: signaturePosition == 'right' ? [bank, sign] : [sign, bank],
          );
        }()
      : null;

  return pw.MultiPage(
    pageTheme: pw.PageTheme(
      pageFormat: pageFormat,
      theme: pdfTheme,
      margin: const pw.EdgeInsets.fromLTRB(36, 34, 36, 26),
      buildBackground: fullPageWatermark
          ? (context) => buildFullPageWatermark(watermarkBytes, watermarkOpacity)
          : null,
      buildForeground: invoice.status == 'declined' ? (context) => buildDeclinedStamp() : null,
    ),
    footer: (context) {
      final last = context.pageNumber == context.pagesCount;
      return pw.Container(
        margin: const pw.EdgeInsets.only(top: 12),
        padding: const pw.EdgeInsets.only(top: 7),
        decoration: const pw.BoxDecoration(
            border: pw.Border(top: pw.BorderSide(color: hairline, width: 0.6))),
        child: pw.Row(
          children: [
            pw.Expanded(
              child: last && thankYouNote.trim().isNotEmpty
                  ? pw.Text(thankYouNote.trim(),
                      style: pw.TextStyle(
                          fontSize: 8.4 * s, fontWeight: pw.FontWeight.bold, color: accent))
                  : pw.SizedBox(),
            ),
            pw.Text(
              showFooterBranding
                  ? 'Page ${context.pageNumber} of ${context.pagesCount}   ·   ${AppConfig.pdfCredit}'
                  : 'Page ${context.pageNumber} of ${context.pagesCount}',
              style: pw.TextStyle(
                  fontSize: PdfLayout.footerBrandingFontSize * s, color: muted),
            ),
          ],
        ),
      );
    },
    build: (context) => [
      letterhead,
      pw.SizedBox(height: 14),
      pw.Container(height: 1.2, color: ink),
      pw.SizedBox(height: 14),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(child: billTo),
          if (shipTo != null) ...[pw.SizedBox(width: 16), pw.Expanded(child: shipTo)],
          pw.SizedBox(width: 16),
          amountCard,
        ],
      ),
      if (customGrid != null) ...[
        pw.SizedBox(height: 12),
        customGrid,
      ],
      pw.SizedBox(height: 18),
      buildInvoiceTable(
        invoice,
        InvoiceTemplate.criza,
        pageFormat,
        headerColor: PdfColors.white,
        textColor: muted,
        showGst: showGst,
        showSlNo: showSlNo,
        showQuantity: showQuantity,
        showDiscount: showDiscount,
        showTypeTag: showTypeTag,
        showAliasName: showAliasName,
        showDescription: showDescription,
        descriptionNewLine: descriptionNewLine,
        businessType: businessType,
        watermarkBytes: fullPageWatermark ? null : watermarkBytes,
        watermarkOpacity: watermarkOpacity,
        tableFontSize: 8.2 * tableItemsScale,
        tableHeaderFontSize: 7 * tableHeaderScale,
        columnScale: tableItemsScale > tableHeaderScale ? tableItemsScale : tableHeaderScale,
        cellPaddingH: 5,
        cellPaddingV: 7,
        border: const pw.TableBorder(
            bottom: pw.BorderSide(color: hairline, width: 0.6)),
        showCgstSgst: showCgstSgst,
        showIgst: showIgst,
        showTaxColumn: showTaxColumn,
        metadataColumns: metadataColumns,
        metadataDatePattern: datePattern,
      ),
      pw.SizedBox(height: 14),
      pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
              child: buildAdditionalNotes(invoice, fontSize: 8.4 * s, accentColor: muted)),
          pw.SizedBox(width: 24),
          buildEnhancedTotals(
            invoice,
            soft,
            ink,
            ink,
            currencySymbol,
            previousBalanceDue: previousBalanceDue,
            showCgstSgst: showCgstSgst,
            showIgst: showIgst,
            showRoundOff: showRoundOff,
            fontSize: 8.8 * totalsScale,
          ),
        ],
      ),
      if (paymentRow != null) ...[
        pw.SizedBox(height: 22),
        paymentRow,
      ],
    ],
  );
}
