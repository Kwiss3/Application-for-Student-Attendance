import 'package:flutter/material.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart'; // นำเข้า package สำหรับการสแกน QR

class QRScanPage extends StatefulWidget {
  @override
  _QRScanPageState createState() => _QRScanPageState();
}

class _QRScanPageState extends State<QRScanPage> {
  final GlobalKey<QRViewState> qrKey =
      GlobalKey<QRViewState>(); // ใช้ QRViewState แทน QrCodeScannerState
  String result = "กรุณาสแกน QR Code";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('QR Scanner')),
      body: Column(
        children: [
          Expanded(
            flex: 4,
            child: Stack(
              children: [
                QRView(
                  key: qrKey,
                  onQRViewCreated: (QRViewController controller) {
                    controller.scannedDataStream.listen((scanData) {
                      setState(() {
                        result = scanData.code; // แสดงผลการสแกน
                      });
                    });
                  },
                ),
                Align(
                  alignment: Alignment.center,
                  child: Container(
                    width: 250,
                    height: 250,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue, width: 2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(child: Text(result, style: TextStyle(fontSize: 18))),
          ),
        ],
      ),
    );
  }
}
