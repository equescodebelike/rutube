import 'package:flutter_inappwebview/flutter_inappwebview.dart';

/// Callback for WebView console messages
typedef WebViewConsoleMessageCallback =
    void Function(
      InAppWebViewController controller,
      ConsoleMessage consoleMessage,
    );

/// Callback for WebView load stop
typedef WebViewLoadStopCallback =
    Future<void> Function(InAppWebViewController controller, Uri? url);

/// Configuration for Rutube mobile player
class RutubeMobileConfig {
  /// Creates configuration for Rutube mobile player.
  ///
  /// [initialSettings] defaults to optimized settings for Rutube playback.
  /// [onConsoleMessage] callback for WebView console messages.
  /// [onLoadStop] callback for when page finishes loading.
  /// [showConsoleMessages] whether to print console messages to debug log.
  const RutubeMobileConfig({
    this.initialSettings,
    this.onConsoleMessage,
    this.onLoadStop,
    this.showConsoleMessages = false,
  });

  /// Initial WebView settings. If null, default settings will be used.
  final InAppWebViewSettings? initialSettings;

  /// Callback for WebView console messages.
  final WebViewConsoleMessageCallback? onConsoleMessage;

  /// Callback for when page finishes loading.
  final WebViewLoadStopCallback? onLoadStop;

  /// Whether to print console messages to debug log.
  final bool showConsoleMessages;
}
