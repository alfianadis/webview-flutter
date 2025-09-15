import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:hrgo_app/webview.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:webview_flutter_android/webview_flutter_android.dart';
import 'package:webview_flutter_wkwebview/webview_flutter_wkwebview.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: SafeArea(child: WebViewPage())),
    );
  }
}

class WebViewPage extends StatefulWidget {
  @override
  State<WebViewPage> createState() => _WebViewPageState();
}

class _WebViewPageState extends State<WebViewPage> {
  late final WebViewController _controller;
  bool _isLoading = true;
  bool _cameraPermissionGranted = false;
  bool _locationPermissionGranted = false;

  InAppWebViewController? webViewController;
  // final url =
  //     "https://innovate.jlm.net.id/presedu/absent";

  String url = 'https://innovate.jlm.net.id/presedu/absent';
  bool isLoading = true;

  // @override
  // void initState() {
  //   super.initState();
  //   _initializeWebView();
  //   _requestPermissions();
  // }

  // Future<void> _initializeWebView() async {
  //   late final PlatformWebViewControllerCreationParams params;

  //   if (WebViewPlatform.instance is WebKitWebViewPlatform) {
  //     params = WebKitWebViewControllerCreationParams(
  //       allowsInlineMediaPlayback: true,
  //       mediaTypesRequiringUserAction: const <PlaybackMediaTypes>{},
  //     );
  //   } else {
  //     params = const PlatformWebViewControllerCreationParams();
  //   }

  //   final WebViewController controller =
  //       WebViewController.fromPlatformCreationParams(params);

  //   // Konfigurasi dasar WebView
  //   await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
  //   await controller.setBackgroundColor(Colors.white);
  //   await controller.enableZoom(false);

  //   // Konfigurasi khusus platform Android
  //   if (controller.platform is AndroidWebViewController) {
  //     final androidController = controller.platform as AndroidWebViewController;
  //     androidController.setMediaPlaybackRequiresUserGesture(false);
  //     await androidController.setOnShowFileSelector(_onFileSelector);
  //     await androidController.setGeolocationEnabled(true);

  //     // Enable additional features
  //     // await androidController.setJavaScriptCanOpenWindowsAutomatically(true);
  //     // await androidController.setSupportMultipleWindows(true);
  //   }

  //   // JavaScript Channel untuk permission handling
  //   await controller.addJavaScriptChannel(
  //     'FlutterPermissionHandler',
  //     onMessageReceived: (JavaScriptMessage message) async {
  //       if (message.message == 'requestCamera') {
  //         await _handleCameraPermission();
  //       } else if (message.message == 'requestLocation') {
  //         await _handleLocationPermission();
  //       }
  //     },
  //   );

  //   // Navigation Delegate
  //   controller.setNavigationDelegate(
  //     NavigationDelegate(
  //       onProgress: (int progress) {},
  //       onPageStarted: (String url) {
  //         setState(() => _isLoading = true);
  //       },
  //       onPageFinished: (String url) {
  //         setState(() => _isLoading = false);
  //         _injectPermissionHandlers();
  //       },
  //       onWebResourceError: (WebResourceError error) {
  //         print('WebView Error: ${error.description}');
  //       },
  //       onNavigationRequest: (NavigationRequest request) {
  //         // Izinkan semua navigasi
  //         return NavigationDecision.navigate;
  //       },
  //     ),
  //   );

  //   // Load URL
  //   await controller.loadRequest(
  //     Uri.parse('https://mozilla.github.io/webrtc-landing/gum_test.html'),
  //   );

  //   setState(() {
  //     _controller = controller;
  //   });
  // }

  // Future<List<String>> _onFileSelector(params) async {
  //   if (!_cameraPermissionGranted) {
  //     await _handleCameraPermission();
  //   }
  //   return [];
  // }

  // Future<void> _handleCameraPermission() async {
  //   try {
  //     final status = await Permission.camera.request();
  //     final granted = status.isGranted;

  //     setState(() => _cameraPermissionGranted = granted);

  //     await _controller.runJavaScript('''
  //       window._cameraPermission = $granted;
  //       if (typeof window._onFlutterCameraPermission === 'function') {
  //         window._onFlutterCameraPermission($granted);
  //       }
  //     ''');
  //   } catch (e) {
  //     print('Camera permission error: $e');
  //   }
  // }

  // Future<void> _handleLocationPermission() async {
  //   try {
  //     final status = await Permission.locationWhenInUse.request();
  //     final granted = status.isGranted;

  //     setState(() => _locationPermissionGranted = granted);

  //     await _controller.runJavaScript('''
  //       window._locationPermission = $granted;
  //       if (typeof window._onFlutterLocationPermission === 'function') {
  //         window._onFlutterLocationPermission($granted);
  //       }
  //     ''');
  //   } catch (e) {
  //     print('Location permission error: $e');
  //   }
  // }

  // Future<void> _injectPermissionHandlers() async {
  //   await _controller.runJavaScript('''
  //     // Initialize with current permission status
  //     window._cameraPermission = ${_cameraPermissionGranted};
  //     window._locationPermission = ${_locationPermissionGranted};

  //     // Override getUserMedia for camera access
  //     if (navigator.mediaDevices && navigator.mediaDevices.getUserMedia) {
  //       const originalGetUserMedia = navigator.mediaDevices.getUserMedia.bind(navigator.mediaDevices);

  //       navigator.mediaDevices.getUserMedia = async (constraints) => {
  //         if (!window._cameraPermission) {
  //           FlutterPermissionHandler.postMessage('requestCamera');

  //           // Wait for permission response
  //           await new Promise((resolve, reject) => {
  //             let attempts = 0;
  //             const checkPermission = () => {
  //               attempts++;
  //               if (window._cameraPermission !== null) {
  //                 if (window._cameraPermission) {
  //                   resolve();
  //                 } else {
  //                   reject(new Error('Camera permission denied'));
  //                 }
  //               } else if (attempts > 30) {
  //                 reject(new Error('Permission request timeout'));
  //               } else {
  //                 setTimeout(checkPermission, 100);
  //               }
  //             };
  //             checkPermission();
  //           });
  //         }

  //         return originalGetUserMedia(constraints);
  //       };
  //     }

  //     // Override geolocation API for location access
  //     if (navigator.geolocation) {
  //       const originalGetCurrentPosition = navigator.geolocation.getCurrentPosition.bind(navigator.geolocation);
  //       const originalWatchPosition = navigator.geolocation.watchPosition.bind(navigator.geolocation);

  //       navigator.geolocation.getCurrentPosition = (success, error, options) => {
  //         if (window._locationPermission) {
  //           return originalGetCurrentPosition(success, error, options);
  //         }

  //         FlutterPermissionHandler.postMessage('requestLocation');

  //         const checkPermission = () => {
  //           if (window._locationPermission === true) {
  //             originalGetCurrentPosition(success, error, options);
  //           } else if (window._locationPermission === false) {
  //             if (error) error({code: 1, message: 'Permission denied'});
  //           } else {
  //             setTimeout(checkPermission, 100);
  //           }
  //         };

  //         checkPermission();
  //       };

  //       navigator.geolocation.watchPosition = (success, error, options) => {
  //         if (window._locationPermission) {
  //           return originalWatchPosition(success, error, options);
  //         }

  //         FlutterPermissionHandler.postMessage('requestLocation');

  //         let watchId;
  //         const checkPermission = () => {
  //           if (window._locationPermission === true) {
  //             watchId = originalWatchPosition(success, error, options);
  //           } else if (window._locationPermission === false) {
  //             if (error) error({code: 1, message: 'Permission denied'});
  //           } else {
  //             setTimeout(checkPermission, 100);
  //           }
  //         };

  //         checkPermission();
  //         return watchId || {};
  //       };
  //     }
  //   ''');
  // }

  // Future<void> _requestPermissions() async {
  //   // Request permissions when app starts
  //   final cameraStatus = await Permission.camera.status;
  //   if (!cameraStatus.isGranted) {
  //     await Permission.camera.request();
  //   }

  //   final locationStatus = await Permission.locationWhenInUse.status;
  //   if (!locationStatus.isGranted) {
  //     await Permission.locationWhenInUse.request();
  //   }

  //   // Untuk Android 10+, perlu meminta background location permission secara terpisah
  //   if (await Permission.locationAlways.isDenied) {
  //     await Permission.locationAlways.request();
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InAppWebView(
          initialUrlRequest: URLRequest(url: WebUri(url)),
          onWebViewCreated: (controller) {
            webViewController = controller;
          },
          onLoadStart: (controller, url) {
            setState(() {
              isLoading = true;
            });
          },
          onLoadStop: (controller, url) {
            setState(() {
              isLoading = false;
            });
          },
          onPermissionRequest: (controller, request) async {
            return PermissionResponse(
              resources: request.resources,
              action: PermissionResponseAction.GRANT,
            );
          },
          initialSettings: InAppWebViewSettings(
            useShouldOverrideUrlLoading: true,
            mediaPlaybackRequiresUserGesture: false,
            useHybridComposition: true,
            allowsInlineMediaPlayback: true,
          ),
        ),
        if (isLoading) const Center(child: CircularProgressIndicator()),
      ],
    );
  }
}
