import 'dart:typed_data';

import 'package:ods_app/l10n/app_localizations.dart';
import 'package:ods_app/l10n/messages.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../../../data/models/delivery.dart';

/// Builds the "Regional dispatch manifest" PDF shared by the Receiver
/// Regional tab and the Manager regional view.
///
/// The document is a single summary table — one row per delivery — for
/// quick scanning by the bus/cargo coordinator. Each row carries the
/// tracking ID, recipient name and phone, destination (region ·
/// district · bus stop), order/item identifiers, and status.
class RegionalManifestPdf {
  RegionalManifestPdf._();

  static const _ink = PdfColor.fromInt(0xFF1A1A2E);
  static const _muted = PdfColor.fromInt(0xFF6B7280);
  static const _accent = PdfColor.fromInt(0xFF0F766E);
  static const _border = PdfColor.fromInt(0xFFE5E7EB);
  static const _surface = PdfColor.fromInt(0xFFF9FAFB);

  static Future<Uint8List> build({
    required List<Delivery> deliveries,
    required AppLocalizations l10n,
    String? branchName,
    String? generatedBy,
  }) async {
    final doc = pw.Document(title: l10n.dispatchManifest);

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.fromLTRB(36, 32, 36, 40),
        header: (context) => _header(
          l10n,
          branchName: branchName == null ? null : _s(branchName),
          generatedBy: generatedBy == null ? null : _s(generatedBy),
          count: deliveries.length,
        ),
        footer: (context) => _footer(context, l10n),
        build: (context) => [
          _summaryTable(deliveries, l10n),
        ],
      ),
    );

    return doc.save();
  }

  // ─── Header / footer ──────────────────────────────────────
  static pw.Widget _header(
    AppLocalizations l10n, {
    required int count,
    String? branchName,
    String? generatedBy,
  }) {
    final generated = l10n.formatDateTime(DateTime.now());
    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'ODS',
                  style: const pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                    color: _accent,
                  ),
                ),
                pw.Text(
                  _s(l10n.dispatchManifest),
                  style: const pw.TextStyle(fontSize: 10, color: _muted),
                ),
              ],
            ),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                pw.Text(
                  _s(l10n.deliveriesCount(count)),
                  style: const pw.TextStyle(
                    fontSize: 11,
                    fontWeight: pw.FontWeight.bold,
                    color: _ink,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  _s(l10n.generatedOn(generated)),
                  style: const pw.TextStyle(fontSize: 9, color: _muted),
                ),
                if (branchName != null && branchName.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    branchName,
                    style: const pw.TextStyle(fontSize: 9, color: _muted),
                  ),
                ],
                if (generatedBy != null && generatedBy.isNotEmpty) ...[
                  pw.SizedBox(height: 2),
                  pw.Text(
                    generatedBy,
                    style: const pw.TextStyle(fontSize: 9, color: _muted),
                  ),
                ],
              ],
            ),
          ],
        ),
        pw.SizedBox(height: 10),
        pw.Divider(color: _accent, thickness: 1.5),
        pw.SizedBox(height: 6),
      ],
    );
  }

  static pw.Widget _footer(pw.Context context, AppLocalizations l10n) {
    return pw.Container(
      alignment: pw.Alignment.centerRight,
      margin: const pw.EdgeInsets.only(top: 8),
      child: pw.Text(
        _s('${l10n.dispatchManifest} · '
            '${context.pageNumber}/${context.pagesCount}'),
        style: const pw.TextStyle(fontSize: 8, color: _muted),
      ),
    );
  }

  // ─── Summary table ────────────────────────────────────────
  static pw.Widget _summaryTable(List<Delivery> deliveries, AppLocalizations l10n) {
    const headerStyle = pw.TextStyle(
      fontSize: 8,
      fontWeight: pw.FontWeight.bold,
      color: PdfColors.white,
    );
    const cellStyle = pw.TextStyle(fontSize: 8.5, color: _ink);

    pw.Widget cell(String text, {pw.TextAlign align = pw.TextAlign.left}) =>
        pw.Padding(
          padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 5),
          child: pw.Text(_s(text), style: cellStyle, textAlign: align),
        );

    pw.Widget head(String text) => pw.Padding(
          padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 5),
          child: pw.Text(_s(text), style: headerStyle),
        );

    return pw.Column(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.Text(
          _s(l10n.manifestSummary),
          style: const pw.TextStyle(
            fontSize: 13,
            fontWeight: pw.FontWeight.bold,
            color: _ink,
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Table(
          border: pw.TableBorder.all(color: _border, width: 0.5),
          columnWidths: const {
            0: pw.FixedColumnWidth(18),
            1: pw.FlexColumnWidth(1.6),
            2: pw.FlexColumnWidth(1.8),
            3: pw.FlexColumnWidth(1.5),
            4: pw.FlexColumnWidth(2.2),
            5: pw.FlexColumnWidth(1.8),
            6: pw.FlexColumnWidth(1.4),
          },
          children: [
            pw.TableRow(
              decoration: const pw.BoxDecoration(color: _accent),
              children: [
                head('#'),
                head(l10n.trackingId),
                head(l10n.recipient),
                head(l10n.phone),
                head(l10n.destination),
                head(l10n.itemsColumn),
                head(l10n.status),
              ],
            ),
            for (var i = 0; i < deliveries.length; i++)
              pw.TableRow(
                decoration: pw.BoxDecoration(
                  color: i.isOdd ? _surface : PdfColors.white,
                ),
                children: [
                  cell('${i + 1}'),
                  cell(deliveries[i].trackingId),
                  cell(deliveries[i].recipientName ?? '-'),
                  cell(deliveries[i].recipientPhone ?? '-'),
                  cell(_destination(deliveries[i], l10n)),
                  cell(_items(deliveries[i])),
                  cell(deliveries[i].status.displayLabel),
                ],
              ),
          ],
        ),
      ],
    );
  }

  // ─── Helpers ──────────────────────────────────────────────
  static String _destination(Delivery d, AppLocalizations l10n) {
    final parts = <String>[
      if (_hasValue(d.destinationRegion)) d.destinationRegion!.trim(),
      if (_hasValue(d.destinationDistrict)) d.destinationDistrict!.trim(),
      if (_hasValue(d.destinationBusStop)) d.destinationBusStop!.trim(),
    ];
    return parts.isEmpty ? l10n.regionalDestination : parts.join(' · ');
  }

  /// Compact one-line summary of the delivery's order identifiers and
  /// items: "EXGO-9982, 2 × Herbal pack".
  static String _items(Delivery d) {
    final items = d.items ?? const [];
    if (items.isEmpty) return '-';
    return items
        .map((item) => item.exgoOrderId?.trim().isNotEmpty == true
            ? item.exgoOrderId!.trim()
            : item.displayLabel)
        .join(', ');
  }

  static bool _hasValue(String? value) => value?.trim().isNotEmpty == true;

  /// The built-in Helvetica font only covers Latin-1. Map common Unicode
  /// punctuation to ASCII and replace anything else it cannot draw so
  /// arbitrary user text (notes, names, addresses) never renders blank.
  static String _s(String value) {
    const replacements = {
      '–': '-', '—': '-', '−': '-',
      '→': '->', '←': '<-',
      '…': '...',
      '‘': "'", '’': "'",
      '“': '"', '”': '"',
      '•': '*',
    };
    final buffer = StringBuffer();
    for (final rune in value.runes) {
      if (rune <= 0xFF) {
        buffer.writeCharCode(rune);
      } else {
        buffer.write(replacements[String.fromCharCode(rune)] ?? '?');
      }
    }
    return buffer.toString();
  }
}
