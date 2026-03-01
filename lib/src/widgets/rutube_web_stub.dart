import 'package:flutter/material.dart';
import '../config/rutube_web_config.dart';

/// Default web player configuration for stub
const defaultWebConfig = RutubeWebConfig();

/// Stub web video player for non-web platforms
class RutubeWeb extends StatelessWidget {
  const RutubeWeb({
    super.key,
    required this.videoUrl,
    this.aspectRatio = 16 / 9,
    this.config = defaultWebConfig,
  });

  final String videoUrl;
  final double aspectRatio;
  final RutubeWebConfig config;

  @override
  Widget build(BuildContext context) {
    return const SizedBox.shrink();
  }
}
