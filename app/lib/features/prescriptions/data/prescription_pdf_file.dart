import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../domain/prescription.dart';

class PrescriptionPdfFile {
  const PrescriptionPdfFile._();

  static Future<Uint8List> build(PrescriptionPdfContent content) {
    final document = pw.Document(title: content.clinicName);
    document.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                content.clinicName,
                style: pw.TextStyle(
                  fontSize: 20,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 16),
              pw.Text('${content.petLabel}: ${content.petName}'),
              pw.SizedBox(height: 6),
              pw.Text('${content.ownerLabel}: ${content.ownerName}'),
              pw.SizedBox(height: 6),
              pw.Text(content.dateLabel),
              pw.SizedBox(height: 6),
              pw.Text(
                '${content.veterinarianLabel}: ${content.veterinarianName}',
              ),
              pw.SizedBox(height: 6),
              pw.Text('${content.licenseLabel}: ${content.license}'),
              pw.SizedBox(height: 6),
              pw.Text('${content.drugLabel}: ${content.drugName}'),
              pw.SizedBox(height: 6),
              pw.Text(content.dose),
              pw.SizedBox(height: 6),
              pw.Text('${content.routeLabel}: ${content.route}'),
              pw.SizedBox(height: 6),
              pw.Text('${content.frequencyLabel}: ${content.frequency}'),
              pw.SizedBox(height: 28),
              pw.Text(
                content.disclaimer,
                style: const pw.TextStyle(fontSize: 10),
              ),
            ],
          );
        },
      ),
    );
    return document.save();
  }
}
