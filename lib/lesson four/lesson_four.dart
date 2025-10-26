import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class LessonFour extends StatefulWidget {
  const LessonFour({super.key});

  @override
  State<LessonFour> createState() => _LessonFourState();
}

class _LessonFourState extends State<LessonFour> {
  WebViewController controller = WebViewController();


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    controller = WebViewController()
  ..setJavaScriptMode(JavaScriptMode.unrestricted)
  ..setNavigationDelegate(
    NavigationDelegate(
      onProgress: (int progress) {
        // Update loading bar.
      },
      onPageStarted: (String url) {},
      onPageFinished: (String url) {},
      onHttpError: (HttpResponseError error) {},
      onWebResourceError: (WebResourceError error) {},
      onNavigationRequest: (NavigationRequest request) {
        if (request.url.startsWith('https://www.youtube.com/')) {
          return NavigationDecision.prevent;
        }
        return NavigationDecision.navigate;
      },
    ),
  )
  ..loadRequest(Uri.parse('https://google.com'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Lesson four")),
      body: WebViewWidget(controller: controller),
      // body: Container(
      //   color: Colors.orange,
      //   margin: EdgeInsets.all(50),
      //   child: Stack(
      //     clipBehavior: Clip.none,
      //     children: [
      //       Positioned(
      //         left: 55,
      //         top: 55,
      //         width: 200,
      //         height: 200,
      //         child: Container(
      //           decoration: BoxDecoration(
      //             color: Colors.brown,
      //             borderRadius: BorderRadius.circular(20),
      //             border: Border.all(color: Colors.white, width: 2),
      //           ),
      //         ),
      //       ),
      //       Positioned(
      //         top: 75,
      //         left: 75,
      //         width: 200,
      //         height: 200,
      //         child: Container(
      //           decoration: BoxDecoration(
      //             color: Colors.deepOrange,
      //             borderRadius: BorderRadius.circular(20),
      //             border: Border.all(color: Colors.white, width: 2),
      //           ),
      //         ),
      //       ),
      //       Positioned(
      //         bottom: 0,
      //         right: -50,
      //         width: 100,
      //         height: 100,
      //         child: Container(
      //           decoration: BoxDecoration(
      //             color: Colors.red,

      //             shape: BoxShape.circle,
      //             border: Border.all(color: Colors.white, width: 2),
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
