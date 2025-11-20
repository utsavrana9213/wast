import 'package:centavizers/utils/globle_export_file.dart';
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CommonWebViewScreen extends StatefulWidget {
  final Map args;
  const CommonWebViewScreen({super.key, required this.args});

  @override
  State<CommonWebViewScreen> createState() => _CommonWebViewScreenState();
}

class _CommonWebViewScreenState extends State<CommonWebViewScreen> {

  final WebViewController controller = WebViewController();
  bool loading = true;

  @override
  void initState() {
    if(widget.args.containsKey('url')){
      // printValue(tag: 'WebView Args : ',widget.args);
      controller
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(const Color(0x00000000))
        ..setNavigationDelegate(
          NavigationDelegate(
            onProgress: (int progress) {debugPrint('Loading progress : $progress%');},
            onPageStarted: (String url) {debugPrint('Page started loading: $url');},
            onPageFinished: (String url) {
              loading = false;
              setState(() {});
              debugPrint('Page finished loading: $url');
            },
            onWebResourceError: (WebResourceError error) {
              debugPrint(
                  "Page resource error: code: ${error.errorCode}\n"
                      "description: ${error.description}\n"
                      "errorType: ${error.errorType}\n"
                      "isForMainFrame: ${error.isForMainFrame}");
            },
            onNavigationRequest: (NavigationRequest request) {
              debugPrint('allowing navigation to ${request.url}');
              return NavigationDecision.navigate;
            },
            onHttpError: (HttpResponseError error) {
              debugPrint('Error occurred on page: ${error.response?.statusCode}');
            },
            onUrlChange: (UrlChange change) {
              debugPrint('url change to ${change.url}');
            },
            onHttpAuthRequest: (HttpAuthRequest request) {debugPrint('url change to ${request.host}');},
          ),
        )
        ..loadRequest(Uri.parse(widget.args['url']));

    }else{
      WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
        Navigator.pop(context);
        
        toastMessage(AppString.somethingWentWrong);
      });
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: const BackButtonWidget(
        //  onPress: (){controller.goBack();}
        ),
        title: Text(widget.args['title']??""),
        titleTextStyle: const TextStyle(color: ColorHelper.primaryColor, fontWeight: FontHelper.bold, fontSize: FontHelper.size_22),
      ),

      body: loading
    ? const Center(child: CircularProgressIndicator(color: ColorHelper.primaryColor))
    : WebViewWidget(controller: controller),
    );
  }
}
