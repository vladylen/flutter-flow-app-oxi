// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/actions/actions.dart' as action_blocks;
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Imports
import 'package:mobile_scanner/mobile_scanner.dart';

class MyCustomScanner extends StatefulWidget {
  const MyCustomScanner({
    Key? key,
    this.width,
    this.height,
    this.onScanAction,
  }) : super(key: key);

  final double? width;
  final double? height;
  final Future<dynamic> Function(String? scannedCode)? onScanAction;

  @override
  _MyCustomScannerState createState() => _MyCustomScannerState();
}

class _MyCustomScannerState extends State<MyCustomScanner> {
  // Контролер для бібліотеки mobile_scanner версії 7.x
  final MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );

  bool _isScanned = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      child: MobileScanner(
        controller: controller,
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;

          if (barcodes.isNotEmpty && !_isScanned) {
            final String? code = barcodes.first.rawValue;

            if (code != null) {
              setState(() {
                _isScanned = true; // Блокуємо повторні сканування
              });

              // Викликаємо Action
              if (widget.onScanAction != null) {
                widget.onScanAction!(code);
              }
            }
          }
        },
      ),
    );
  }
}
