import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../data/resume_viewer_models.dart';

/// Generates a multi-page sample resume PDF for preview.
abstract final class ResumePdfGenerator {
  static Future<Uint8List> generate(ResumeViewerViewModel vm) async {
    final doc = pw.Document();

    doc.addPage(
      _page(
        title: vm.name,
        subtitle: vm.position,
        body: [
          _heading('Professional Summary'),
          pw.Text(
            'Results-driven ${vm.position} with ${vm.experience} of experience '
            'building enterprise mobile applications. Expert in Flutter, clean '
            'architecture, and cross-platform development.',
          ),
          pw.SizedBox(height: 16),
          _heading('Contact'),
          pw.Text('Email: ${vm.name.toLowerCase().replaceAll(' ', '.')}@email.com'),
          pw.Text('Location: Islamabad, Pakistan'),
          pw.Text('Match Score: ${vm.matchScore}%'),
        ],
      ),
    );

    doc.addPage(
      _page(
        title: 'Work Experience',
        subtitle: vm.name,
        body: [
          for (final exp in vm.workExperience) ...[
            _heading(exp.role),
            pw.Text('${exp.company} · ${exp.duration}'),
            pw.SizedBox(height: 8),
            pw.Text(
              'Delivered high-quality software solutions, collaborated with '
              'cross-functional teams, and maintained scalable codebases.',
            ),
            pw.SizedBox(height: 14),
          ],
        ],
      ),
    );

    doc.addPage(
      _page(
        title: 'Skills & Education',
        subtitle: vm.name,
        body: [
          _heading('Technical Skills'),
          pw.Wrap(
            spacing: 6,
            runSpacing: 6,
            children: vm.skills
                .map((s) => pw.Container(
                      padding: const pw.EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: pw.BoxDecoration(
                        border: pw.Border.all(color: PdfColors.grey300),
                        borderRadius: pw.BorderRadius.circular(4),
                      ),
                      child: pw.Text(s, style: const pw.TextStyle(fontSize: 10)),
                    ))
                .toList(),
          ),
          pw.SizedBox(height: 16),
          _heading('Education'),
          pw.Text(vm.education.degree),
          pw.Text(vm.education.institution),
          pw.Text('Graduation: ${vm.education.graduation}'),
        ],
      ),
    );

    doc.addPage(
      _page(
        title: 'Certifications & Projects',
        subtitle: vm.name,
        body: [
          _heading('Certifications'),
          for (final cert in vm.certifications)
            pw.Bullet(text: cert),
          pw.SizedBox(height: 16),
          _heading('Selected Projects'),
          pw.Bullet(text: 'Recruitment Management System — Flutter & Firebase'),
          pw.Bullet(text: 'AI Chatbot — NLP & TensorFlow Lite'),
          pw.Bullet(text: 'E-Commerce Application — REST API & Stripe'),
        ],
      ),
    );

    return doc.save();
  }

  static pw.Page _page({
    required String title,
    required String subtitle,
    required List<pw.Widget> body,
  }) {
    return pw.Page(
      pageFormat: PdfPageFormat.a4,
      build: (context) => pw.Padding(
        padding: const pw.EdgeInsets.all(40),
        child: pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text(
              title,
              style: pw.TextStyle(
                fontSize: 22,
                fontWeight: pw.FontWeight.bold,
                color: PdfColor.fromHex('7030C8'),
              ),
            ),
            pw.Text(subtitle, style: const pw.TextStyle(fontSize: 12)),
            pw.Divider(color: PdfColor.fromHex('7030C8')),
            pw.SizedBox(height: 12),
            ...body,
          ],
        ),
      ),
    );
  }

  static pw.Widget _heading(String text) {
    return pw.Padding(
      padding: const pw.EdgeInsets.only(bottom: 6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 14,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }
}
