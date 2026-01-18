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

import '/custom_code/widgets/index.dart';
import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

import 'package:webview_flutter/webview_flutter.dart';
import 'package:flutter/foundation.dart'; // Для kIsWeb
import 'dart:async';

// Імпорти для PWA (universal_html)
import 'package:universal_html/html.dart' as html;
import 'package:universal_html/js.dart' as js;

class RecaptchaV3Generator extends StatefulWidget {
  const RecaptchaV3Generator({
    Key? key,
    this.width,
    this.height,
    required this.siteKey,
    required this.onTokenReceived,
  }) : super(key: key);

  final double? width;
  final double? height;
  final String siteKey;
  final Future<dynamic> Function() onTokenReceived;

  @override
  State<RecaptchaV3Generator> createState() => _RecaptchaV3GeneratorState();
}

class _RecaptchaV3GeneratorState extends State<RecaptchaV3Generator> {
  WebViewController? _mobileController;
  bool _isReady = false;
  StreamSubscription? _webListener; // Слухач подій для вебу

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _initWebRecaptcha();
    } else {
      _initMobileWebView();
    }
  }

  @override
  void dispose() {
    _webListener?.cancel(); // Прибираємо слухача при виході
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // 🌍 WEB LOGIC (PWA) - EVENT BASED (Надійний метод)
  // ---------------------------------------------------------------------------
  void _initWebRecaptcha() {
    print("WEB: Starting Recaptcha Init...");

    // 1. Створюємо "вуха" для Dart - слухаємо подію з JS
    _webListener = html.window.on['recaptcha-token-received'].listen((event) {
      final customEvent = event as html.CustomEvent;
      final token = customEvent.detail;
      print("WEB: Caught token in Dart! -> $token");
      _handleToken(token);
    });

    // 2. Ін'єктуємо скрипт Google, якщо його немає
    final scriptId = 'recaptcha-script-v3';
    if (html.document.getElementById(scriptId) == null) {
      final script = html.ScriptElement()
        ..id = scriptId
        ..src =
            'https://www.google.com/recaptcha/api.js?render=${widget.siteKey}'
        ..async = true
        ..defer = true;

      html.document.head?.append(script);

      script.onLoad.listen((_) {
        print("WEB: Script loaded via HTML tag");
        _executeWebJS();
      });
    } else {
      print("WEB: Script already exists, executing logic...");
      // Даємо невелику затримку, щоб переконатися, що об'єкт grecaptcha готовий
      Future.delayed(const Duration(milliseconds: 1000), _executeWebJS);
    }

    setState(() {
      _isReady = true;
    });
  }

  void _executeWebJS() {
    // 3. Запускаємо чистий JS код, який отримає токен і кине Event
    // Ми не використовуємо складні Dart-JS проміси, ми просто виконуємо рядок коду.

    final String jsLogic = '''
      console.log("JS: Checking grecaptcha...");
      if (typeof grecaptcha !== 'undefined') {
        grecaptcha.ready(function() {
          console.log("JS: grecaptcha ready, executing...");
          grecaptcha.execute('${widget.siteKey}', {action: 'signup'}).then(function(token) {
            console.log("JS: Token received, dispatching event...");
            // Створюємо подію, яку почує Dart
            window.dispatchEvent(new CustomEvent('recaptcha-token-received', { detail: token }));
          });
        });
      } else {
        console.error("JS: grecaptcha is undefined!");
        // Пробуємо ще раз через 1 сек (рекурсія)
        setTimeout(function() { 
             // Цей код ми не можемо легко викликати повторно звідси, 
             // тому сподіваємось на таймер в Dart або перезавантаження сторінки
             console.log("JS: Please reload page or wait.");
        }, 1000);
      }
    ''';

    // Виконуємо цей блок JS на сторінці
    try {
      js.context.callMethod('eval', [jsLogic]);
    } catch (e) {
      print("WEB: JS Execution Error: $e");
    }
  }

  // ---------------------------------------------------------------------------
  // 📱 MOBILE LOGIC (WebView) - Без змін
  // ---------------------------------------------------------------------------
  void _initMobileWebView() {
    final WebViewController controller = WebViewController();
    controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    controller.setBackgroundColor(const Color(0x00000000));
    controller
      ..setNavigationDelegate(
        NavigationDelegate(
          onWebResourceError: (WebResourceError error) {
            print('WebView error: ${error.description}');
          },
        ),
      )
      ..addJavaScriptChannel(
        'RecaptchaChannel',
        onMessageReceived: (JavaScriptMessage message) {
          final token = message.message;
          _handleToken(token);
        },
      )
      ..loadHtmlString(_getHtmlContent(), baseUrl: 'https://rc.oxi.ua/');

    _mobileController = controller;
    setState(() {
      _isReady = true;
    });
  }

  String _getHtmlContent() {
    return '''
      <!DOCTYPE html>
      <html>
        <head>
          <meta name="viewport" content="width=device-width, initial-scale=1.0">
          <script src="https://www.google.com/recaptcha/api.js?render=${widget.siteKey}"></script>
        </head>
        <body style="background-color: transparent; margin: 0; padding: 0;">
          <script>
            var checkCount = 0;
            function executeRecaptcha() {
                if (typeof grecaptcha !== 'undefined' && grecaptcha.ready) {
                    grecaptcha.ready(function() {
                      grecaptcha.execute('${widget.siteKey}', {action: 'signup'}).then(function(token) {
                        if(window.RecaptchaChannel){
                           window.RecaptchaChannel.postMessage(token);
                        }
                      });
                    });
                } else {
                    checkCount++;
                    if (checkCount < 50) { 
                        setTimeout(executeRecaptcha, 100);
                    }
                }
            }
            executeRecaptcha();
          </script>
        </body>
      </html>
    ''';
  }

  // ---------------------------------------------------------------------------
  // 🤝 SHARED LOGIC
  // ---------------------------------------------------------------------------
  void _handleToken(dynamic token) {
    if (token != null && token.toString().isNotEmpty) {
      print("Global Handle Token: $token");
      FFAppState().update(() {
        FFAppState().tempRecaptchaToken = token.toString();
      });
      widget.onTokenReceived();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return SizedBox(width: widget.width, height: widget.height);
    }
    if (!_isReady || _mobileController == null) return Container();
    return SizedBox(
      width: widget.width ?? 1.0,
      height: widget.height ?? 1.0,
      child: WebViewWidget(controller: _mobileController!),
    );
  }
}
