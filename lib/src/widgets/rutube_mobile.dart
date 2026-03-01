import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../config/rutube_mobile_config.dart';

/// Default mobile player configuration
const defaultMobileConfig = RutubeMobileConfig();

/// Mobile video player for Rutube using InAppWebView
class RutubeMobile extends StatefulWidget {
  /// Creates a mobile Rutube video player.
  ///
  /// [videoUrl] must be a valid Rutube video URL.
  /// [aspectRatio] defaults to 16:9.
  /// [config] configuration for mobile player.
  const RutubeMobile({
    super.key,
    required this.videoUrl,
    this.aspectRatio = 16 / 9,
    this.config = defaultMobileConfig,
  });

  final String videoUrl;
  final double aspectRatio;
  final RutubeMobileConfig config;

  @override
  State<RutubeMobile> createState() => _RutubeMobileState();
}

class _RutubeMobileState extends State<RutubeMobile> {
  late final InAppWebViewController controller;

  /// Default WebView settings for Rutube player
  InAppWebViewSettings _getDefaultSettings() {
    return InAppWebViewSettings(
      javaScriptEnabled: true,
      mediaPlaybackRequiresUserGesture: false,
      allowsInlineMediaPlayback: true,
      allowsAirPlayForMediaPlayback: true,
      allowsPictureInPictureMediaPlayback: true,
      iframeAllow: 'autoplay; fullscreen; encrypted-media',
    );
  }

  /// Injects JavaScript to handle Rutube player events
  Future<void> _injectPlayerScripts(InAppWebViewController controller) async {
    await controller.evaluateJavascript(
      source: '''
        (function() {
          window.addEventListener('message', function (event) {
            try {
              var message = JSON.parse(event.data);
              console.log('Player event:', message.type);
              switch (message.type) {
                case 'player:ready':
                  console.log('Player ready');
                  var iframe = document.querySelector('iframe');
                  if (iframe && iframe.contentWindow) {
                    iframe.contentWindow.postMessage(JSON.stringify({
                      type: 'player:play',
                      data: {}
                    }), '*');
                  }
                  break;
                case 'player:changeState':
                  console.log('Player state:', message.data.state);
                  break;
                case 'player:error':
                  console.log('Player error');
                  setTimeout(function() {
                    var iframe = document.querySelector('iframe');
                    if (iframe && iframe.contentWindow) {
                      iframe.contentWindow.postMessage(JSON.stringify({
                        type: 'player:play',
                        data: {}
                      }), '*');
                    }
                  }, 1000);
                  break;
              }
            } catch (e) {
              console.log('Error parsing message:', e);
            }
          });
        })();
      ''',
    );
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: widget.aspectRatio,
      child: InAppWebView(
        initialUrlRequest: URLRequest(url: WebUri(widget.videoUrl)),
        initialSettings: widget.config.initialSettings ?? _getDefaultSettings(),
        onWebViewCreated: (controller) {
          this.controller = controller;
        },
        onLoadStop: (controller, url) async {
          await _injectPlayerScripts(controller);
          if (widget.config.onLoadStop != null) {
            await widget.config.onLoadStop!(controller, url);
          }
        },
        onConsoleMessage: (controller, consoleMessage) {
          if (widget.config.showConsoleMessages) {
            debugPrint('Rutube WebView Console: ${consoleMessage.message}');
          }
          if (widget.config.onConsoleMessage != null) {
            widget.config.onConsoleMessage!(controller, consoleMessage);
          }
        },
      ),
    );
  }
}
