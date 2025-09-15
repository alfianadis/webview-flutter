// import 'package:flutter/material.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:flutter_webview_pro/webview_flutter.dart';

// class WebViewWithPermissions extends StatefulWidget {
//   @override
//   State<WebViewWithPermissions> createState() => _WebViewWithPermissionsState();
// }

// class _WebViewWithPermissionsState extends State<WebViewWithPermissions> {
//   late WebViewController _controller;

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions().then((_) => _initWebView());
//   }

//   Future<void> _requestPermissions() async {
//     await [
//       Permission.camera,
//       Permission.microphone,
//       Permission.location,
//     ].request();
//   }

//   void _initWebView() {
//     _controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setAllowsInlineMediaPlayback(true)
//       ..setGeolocationEnabled(true)
//       ..loadRequest(Uri.parse('https://innovate.jlm.net.id/presedu/absent'));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('PresEdu Absent')),
//       body: WebView(controller: _controller),
//     );
//   }
// }
