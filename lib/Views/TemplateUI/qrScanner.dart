import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class qrScanner extends StatefulWidget {
  const qrScanner({Key? key}) : super(key: key);

  @override
  State<qrScanner> createState() => _qrScannerState();
}

class _qrScannerState extends State<qrScanner> with WidgetsBindingObserver {
  final MobileScannerController controller = MobileScannerController();
  final ImagePicker _picker = ImagePicker();
  BarcodeCapture? result;
  bool isTorchOn = false;
  bool isProcessingCode = false;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      controller.stop();
    } else if (state == AppLifecycleState.resumed) {
      controller.start();
    }
  }

  Future<void> _takePicture() async {
    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.camera);

      if (pickedFile != null) {
        setState(() {
          isProcessingCode = true;
        });

        final BarcodeCapture? result =
            await controller.analyzeImage(pickedFile.path);

        setState(() {
          isProcessingCode = false;
        });

        if (result != null) {
          log('Tìm thấy mã QR: ${result.barcodes.first.rawValue}');
          // Get.back(result: result.barcodes.first.rawValue);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Không tìm thấy mã QR trong ảnh này')));
        }
      }
    } catch (e) {
      setState(() {
        isProcessingCode = false;
      });
      log('Lỗi khi phân tích ảnh: $e');
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Có lỗi xảy ra khi phân tích ảnh')));
    }
  }

  Future<void> _analyzeImageFromGallery() async {
    try {
      final XFile? pickedFile =
          await _picker.pickImage(source: ImageSource.gallery);

      if (pickedFile != null) {
        setState(() {
          isProcessingCode = true;
        });

        final BarcodeCapture? result =
            await controller.analyzeImage(pickedFile.path);

        setState(() {
          isProcessingCode = false;
        });

        if (result != null) {
          //capture.barcodes.first.rawValue
          log('Tìm thấy mã QR: ${result.barcodes.first.rawValue}');
          // Get.back(result: result.barcodes.first.rawValue);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Không tìm thấy mã QR trong ảnh này')));
        }
      }
    } catch (e) {
      setState(() {
        isProcessingCode = false;
      });
      log('Lỗi khi phân tích ảnh: $e');
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Có lỗi xảy ra khi phân tích ảnh')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (result != null && result!.barcodes.isNotEmpty) {
          Get.back(result: result!.barcodes.first.rawValue);
        } else {
          Get.back(result: 'nodata popscope');
        }
        return false;
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          // backgroundColor: Colors.black.withValues(alpha: 0.3),
          backgroundColor: Colors.transparent,
          elevation: 0,
          // title: Text(
          //   'QR',
          //   style: TextStyle(
          //     color: Colors.white,
          //     fontWeight: FontWeight.bold,
          //   ),
          // ),
          centerTitle: true,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Get.back(result: 'nodata back');
            },
          ),
          actions: [
            IconButton(
              icon: Icon(
                isTorchOn ? Icons.flash_on : Icons.flash_off,
                color: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  isTorchOn = !isTorchOn;
                  controller.toggleTorch();
                });
              },
            ),
            IconButton(
              icon: Icon(Icons.image, color: Colors.white),
              onPressed: _analyzeImageFromGallery,
            ),
            IconButton(
              icon: Icon(Icons.camera, color: Colors.white),
              onPressed: _takePicture,
            ),
          ],
        ),
        body: Stack(
          children: [
            MobileScanner(
              controller: controller,
              onDetect: (capture) {
                setState(() {
                  result = capture;
                });
                if (capture.barcodes.isNotEmpty) {
                  log(capture.barcodes.first.rawValue!);
                  Get.back(result: capture.barcodes.first.rawValue);
                }
              },
            ),
            ClipPath(
              clipper: CustomClipPath(),
              child: Container(
                color: Colors.black.withValues(
                  alpha: 0.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomClipPath extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final squareSize = size.width * 0.8;
    final borderRadius = 10.0;

    final left = (size.width - squareSize) / 2;
    final top = (size.height - squareSize) / 2;
    final right = left + squareSize;
    final bottom = top + squareSize;

    final fullScreen = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final scanWindow = Path()
      ..addRRect(
        RRect.fromLTRBAndCorners(
          left,
          top,
          right,
          bottom,
          topLeft: Radius.circular(borderRadius),
          topRight: Radius.circular(borderRadius),
          bottomLeft: Radius.circular(borderRadius),
          bottomRight: Radius.circular(borderRadius),
        ),
      );

    return Path.combine(
      PathOperation.difference,
      fullScreen,
      scanWindow,
    );
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}
