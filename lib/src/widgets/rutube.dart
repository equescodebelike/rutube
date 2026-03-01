import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../utils/url_parser.dart';
import 'rutube_web_stub.dart' if (dart.library.js_interop) 'rutube_web.dart';
import 'rutube_mobile.dart';
import '../config/rutube_web_config.dart';
import '../config/rutube_mobile_config.dart';

/// This widget automatically detects the platform and uses the appropriate
/// player implementation:
/// - Web: Uses HTML5 iframe via [RutubeWeb]
/// - Mobile: Uses InAppWebView via [RutubeMobile]
class Rutube extends StatelessWidget {
  /// Creates a Rutube video player.
  ///
  /// [videoUrl] must be a valid Rutube video URL.
  /// [aspectRatio] defaults to 16:9.
  /// [webConfig] configuration for web platform.
  /// [mobileConfig] configuration for mobile platform.
  const Rutube({
    required this.videoUrl,
    this.aspectRatio = 16 / 9,
    this.webConfig = defaultWebConfig,
    this.mobileConfig = defaultMobileConfig,
    super.key,
  });

  /// The URL of the Rutube video to play.
  final String videoUrl;

  /// The aspect ratio of the video player.
  final double aspectRatio;

  /// Configuration for web platform.
  final RutubeWebConfig webConfig;

  /// Configuration for mobile platform.
  final RutubeMobileConfig mobileConfig;

  @override
  Widget build(BuildContext context) {
    if (!isRutubeUrl(videoUrl)) {
      throw UnimplementedError(
        'Unsupported video URL. Only Rutube URLs are supported.',
      );
    }

    final embedUrl = parseRutubeUrl(videoUrl);

    if (kIsWeb || kIsWasm) {
      return RutubeWeb(
        videoUrl: embedUrl,
        aspectRatio: aspectRatio,
        config: webConfig,
      );
    } else {
      return RutubeMobile(
        videoUrl: embedUrl,
        aspectRatio: aspectRatio,
        config: mobileConfig,
      );
    }
  }
}
