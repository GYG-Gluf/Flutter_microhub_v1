import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:easybook/app/extensions.dart';
import 'package:easybook/domain/models/backend_models.dart';
import 'package:easybook/presentation/resources/values_manager.dart';
import 'package:flutter/services.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';
import 'package:share_plus/share_plus.dart';

import 'assets_manager.dart';
import 'local_numbers_converter.dart';

class AppPdfGenerator {
  // static late final Font _ttfBoldEN;
  // static late final Font _ttfRegularEN;

  static late final Uint8List logoBytes;
  static late final Uint8List alarmBytes;
  static late final Uint8List sparkleBytes;
  static const double point = 1.0;
  static const double inch = 72.0;
  static const double cm = inch / 2.54;
  static const double mm = inch / 25.4;

  static const PdfPageFormat _pageFormat =
      PdfPageFormat(120 * mm, double.infinity, marginAll: 0.2 * mm);
  static late final Font _ttfBoldAr;
  static late final TextStyle _arTextStyle;

  static _initArabicFont() async {
    _ttfBoldAr = Font.ttf(
        (await rootBundle.load("assets/fonts/Cairo/Cairo-SemiBold.ttf")));
    _arTextStyle = TextStyle(
      fontSize: 9.5,
      font: _ttfBoldAr,
      height: 1,
      color: PdfColor.fromInt(0xFF000000),
      fontFallback: [Font.courier()],
    );
  }

  static init() async {
    final ByteData byteList = (await rootBundle.load(ImageAssets.success));
    final ByteData alarmBytesList = (await rootBundle.load(ImageAssets.alarm));
    final ByteData sparkleBytesList =
        (await rootBundle.load(ImageAssets.sparkle));
    logoBytes = (byteList.buffer.asUint8List());
    alarmBytes = (alarmBytesList.buffer.asUint8List());
    sparkleBytes = (sparkleBytesList.buffer.asUint8List());
    _initArabicFont();
  }

  static shareReceipt(OrderReceipt receipt) async {
    /* -------------------------------- Document -------------------------------- */
    final Document pdf = Document();
    pdf.addPage(_createReceiptPage(receipt));
    final bytes = await pdf.save();

    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/${receipt.id}.pdf');
    await file.writeAsBytes(bytes);
    Share.shareXFiles([XFile(file.path)], text: receipt.message);
  }

  static openReceipt(OrderReceipt receipt) async {
    /* -------------------------------- Document -------------------------------- */
    final Document pdf = Document();
    pdf.addPage(_createReceiptPage(receipt));
    final bytes = await pdf.save();

    final directory = await getTemporaryDirectory();
    final file = File('${directory.path}/${receipt.id}.pdf');
    await file.writeAsBytes(bytes);
    OpenFile.open(file.path);
  }

  static List<String> _getMessage(OrderReceipt receipt) {
    debugPrint(receipt.message);
    String text = (receipt.message).replaceAll("🌸", "").replaceAll("💕", "");

    if (text.contains("\n")) {
      final initial = text.split("\n");
      if (initial.length == 3) {
        final result = _getDateMessage(receipt.orderDate.toLocal()).split("\n");
        /* --------------------------- Client Name Message -------------------------- */
        result.insert(
          0,
          initial.first,
        );
        return result;
      }
    }
    return [text];
  }

  static String _getDateMessage(DateTime day) {
    return """تم تأكيد موعدك بنجاح بتاريخ ${NumbersLocalization.convertToAr("${day.year}/${day.month}/${day.day}")} الساعه ${(day.localTimeFormat).orEmpty()}\nنتطلع لخدمتِك ومنحِك تجربة ممیزة!""";
  }

  /* -------------------------------------------------------------------------- */
  /*                                Receipt Page                                */
  /* -------------------------------------------------------------------------- */
  static _createReceiptPage(OrderReceipt receipt) {
    debugPrint(receipt.services.first.enName.toString());
    List<String> message = _getMessage(receipt);
    double discount = receipt.discount <= 0
        ? 0
        : (receipt.services.fold(0.0, (sum, service) => sum + service.price) -
                receipt.totalPayment)
            .roundToDouble();

    bool isRefund = receipt.totalPayment < 0;
    double totalRefund = receipt.totalPayment * -1;
    double totalPaymentValue = isRefund ? totalRefund : receipt.totalPayment;

    return Page(
      pageFormat: _pageFormat,
      textDirection: TextDirection.ltr,
      // theme: ThemeData.withFont(),
      build: (Context context) {
        return Directionality(
          textDirection: TextDirection.ltr,
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                stops: [0.7, 1],
                colors: [
                  PdfColor.fromInt(0xffd79961),
                  PdfColor.fromInt(0xffefd6c0),
                ],
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(
                vertical: AppPadding.p30,
                horizontal: AppPadding.p20,
              ),
              decoration: const BoxDecoration(
                color: PdfColor.fromInt(0xffffffff),
                borderRadius: BorderRadius.all(Radius.circular(AppSize.s10)),
              ),
              child: Column(
                children: [
                  /* ---------------------------------- Icon ---------------------------------- */
                  Center(
                    child: Image(
                      MemoryImage(logoBytes),
                      height: AppSize.s80,
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(height: AppSize.s30),
                  /* -------------------------------- Order Id -------------------------------- */
                  Text(
                    "Order",
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: AppSize.s10),
                  Text(
                    (receipt.order?.invoiceNumber).orEmpty(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: const PdfColor.fromInt(0xffd79961),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: AppSize.s30),
                  /* ------------------------------- Recipe Type ------------------------------ */

                  Text(
                    "ACCOUNTANT RECIPE",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: AppSize.s10),
                  /* --------------------------------- Message -------------------------------- */
                  if (message.length == 1)
                    Text(
                      message.first,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: _arTextStyle,
                    ),

                  if (message.length == 3) ...[
                    /* ------------------------------------ - ----------------------------------- */
                    Text(
                      message[0],
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: _arTextStyle.copyWith(
                        color: PdfColor.fromInt(0xFF8f92a1),
                      ),
                    ),
                    /* ------------------------------------ - ----------------------------------- */
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppPadding.p20),
                      child: Text(
                        message[1],
                        textAlign: TextAlign.center,
                        textDirection: TextDirection.rtl,
                        style: _arTextStyle.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),

                    /* ------------------------------------ - ----------------------------------- */
                    Text(
                      message[2],
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                      style: _arTextStyle.copyWith(
                        color: PdfColor.fromInt(0xFF8f92a1),
                      ),
                    ),
                    /* ------------------------------------ - ----------------------------------- */
                  ],

                  SizedBox(height: AppSize.s30),
                  if (receipt.showPrices) ...[
                    /* ------------------------------ Total Payment ----------------------------- */
                    Text(
                      isRefund ? "Total Refund" : "Total Payment",
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppSize.s7),
                    /* ------------------------------- Total Pice ------------------------------- */
                    Text(
                      totalPaymentValue == 0 && !isRefund
                          ? "Free"
                          : "$totalPaymentValue SAR",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: AppSize.s20),
                  ],
                  // /* ---------------------------- Services Builder ---------------------------- */
                  if (receipt.services.isNotEmpty && !isRefund) ...[
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Services",
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: PdfColor.fromInt(0xFF8f92a1),
                          fontSize: 13,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    ...(receipt.services).map(
                      (service) => getRecieptSevice(
                        name: service.enName,
                        duration: service.duration.inMinutes,
                        price: service.price,
                        showPrice: receipt.showPrices,
                      ),
                    ),
                    SizedBox(height: AppSize.s20)
                  ],

                  /* ----------------------------- Remaining Part ----------------------------- */
                  if (receipt.showPrices && !isRefund)
                    Row(
                      children: [
                        if (discount != 0)
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Text(
                                  "Discount ",
                                  style: const TextStyle(
                                    fontSize: 10,
                                  ),
                                ),
                                Text(
                                  "$discount SAR",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const PdfColor.fromInt(0xffE82E3F),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                "Remaining ",
                                style: const TextStyle(
                                  fontSize: 10,
                                ),
                              ),
                              Text(
                                "${receipt.remaining} SAR",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: const PdfColor.fromInt(0xffd79961),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                  SizedBox(height: AppSize.s5),
                  if (receipt.order != null)
                    BarcodeWidget(
                      data: receipt.order!.id,
                      height: AppSize.s80,
                      width: AppSize.s80,
                      // color: const PdfColor.fromInt(0xffd79961),
                      barcode: Barcode.qrCode(
                        errorCorrectLevel: BarcodeQRCorrectionLevel.low,
                      ),
                    ),
                  SizedBox(height: AppSize.s5),
                  /* -------------------------------------------------------------------------- */
                  /*                              Reservation date                              */
                  /* -------------------------------------------------------------------------- */
                  if (!isRefund) ...[
                    Text(
                      "Starts",
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppSize.s5),
                    /* ------------------------------- Total Pice ------------------------------- */
                    Text(
                      receipt.orderDate.toLocal().enDateTimeFormat,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  static getRecieptSevice({
    required String name,
    required int duration,
    required double price,
    bool showPrice = true,
  }) =>
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            margin: const EdgeInsets.only(bottom: 12),
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              color: const PdfColor.fromInt(0xfff2f2f2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image(
              MemoryImage(sparkleBytes),
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(width: 5),
          /* -------------------------------------------------------------------------- */
          /*                            Service Name Builder                            */
          /* -------------------------------------------------------------------------- */
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 5),
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 2),
                Row(children: [
                  Image(
                    MemoryImage(alarmBytes),
                    fit: BoxFit.contain,
                    height: 12,
                  ),
                  SizedBox(width: 5),
                  Text(
                    "$duration Min",
                    style: const TextStyle(
                      fontSize: 9,
                    ),
                  ),
                ]),
              ],
            ),
          ),
          /* -------------------------------------------------------------------------- */
          /*                                    Price                                   */
          /* -------------------------------------------------------------------------- */
          if (showPrice)
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                SizedBox(height: 10),
                Center(
                  child: Text(
                    "$price SAR",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            )
        ],
      );
}
