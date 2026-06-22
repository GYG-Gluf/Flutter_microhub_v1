import 'package:easy_localization/easy_localization.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/presentation/resources/color_manager.dart';
import 'package:easybook/presentation/resources/strings_manager.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
// تم تعطيل المكتبة القديمة هنا
// import 'package:flutter_html_to_pdf/flutter_html_to_pdf.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdfx/pdfx.dart';

class HtmlToPdfExample extends StatelessWidget {
  final String pdf;
  const HtmlToPdfExample({
    super.key,
    required this.pdf,
  });

  Future<String> convertAndView(BuildContext context, String pdf) async {
    // تم تعطيل أكواد المكتبة القديمة مؤقتاً لتخطي مشكلة الـ Build
    /*
    final directory = await getApplicationDocumentsDirectory();
    final targetPath = directory.path;
    final targetFileName = "example";
    try {
      final generatedPdfFile = await FlutterHtmlToPdf.convertFromHtmlContent(
        pdf,
        targetPath,
        targetFileName,
      );

      if (await generatedPdfFile.exists()) {
        return generatedPdfFile.path;
      } else {
        print("PDF generation failed");
        return "";
      }
    } catch (e) {
      return "";
      print("Error: $e");
    }
    */
    return ""; // إرجاع مسار فارغ مؤقتاً
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorManager.primary,
        title: Text(
          AppStrings.reports.tr(),
        ),
        titleTextStyle: context.theme.appBarTheme.titleTextStyle?.copyWith(
          color: ColorManager.white,
        ),
        toolbarHeight: AppSize.s70,
      ),
      body: FutureBuilder(
          future: convertAndView(context, pdf),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              // حماية إضافية عشان التطبيق ما يقفلش لو المسار فارغ
              if (snapshot.data == null || snapshot.data!.isEmpty) {
                return const Center(
                  child: Text(
                    "ميزة طباعة التقارير معطلة مؤقتاً للتحديث",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                );
              }
              return PdfView(
                  controller: PdfController(
                document: PdfDocument.openFile(snapshot.data!),
              ));
            } else {
              return const Center(child: CircularProgressIndicator());
            }
          }),
    );
  }
}