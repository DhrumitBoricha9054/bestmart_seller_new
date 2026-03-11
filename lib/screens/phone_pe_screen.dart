
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:one_context/one_context.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

import 'main.dart';


class PhonePeWebViewPage extends StatefulWidget {
  final String url;

  PhonePeWebViewPage({required this.url});

  @override
  _PhonePeWebViewPageState createState() => _PhonePeWebViewPageState();
}

class _PhonePeWebViewPageState extends State<PhonePeWebViewPage> {
  WebViewController _controller = WebViewController();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Initialize WebView on iOS
    _initWebViewController();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      loadInitialUrl();
    });
  }

  void _initWebViewController() {
    late final PlatformWebViewControllerCreationParams params;
    if (WebViewPlatform.instance is WebKitWebViewPlatform) {
      params = WebKitWebViewControllerCreationParams(
        allowsInlineMediaPlayback: true,
        mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
      );
    } else {
      params = const PlatformWebViewControllerCreationParams();
    }

    _controller = WebViewController.fromPlatformCreationParams(params)
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(const Color(0x00000000))
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            // Update loading bar.
          },
          onPageStarted: (String url) {},
          onPageFinished: (String url) {

            // if (url.contains("/paytm/payment/callback")) {
            //   getData();
            // }

            if (url.contains("/phonepe/payment/callback")) {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>  Main()),
                      (route) => false);
            }

            print(".......... On Page Finished ..............");

          },
          onWebResourceError: (WebResourceError error) {
            print("URL LOAD ERROR: ${error.errorCode} ${error.description}");
          },
          onNavigationRequest: (NavigationRequest request) {
            if (request.url.startsWith('https://www.youtube.com/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },
        ),
      );
  }

  void loadInitialUrl() {

    print(widget.url);

    if (_controller != null) {
      _controller.loadRequest(Uri.parse(widget.url));
    } else {
      // Handle the case where _webViewController is null
      print("WebViewController is not initialized.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text('Payment with Phonepe'),
      ),
      body: Stack(
        children: <Widget>[
          WebViewWidget(controller: _controller),
        ],
      ),
    );
  }
}
