import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:web/web.dart' as web;
import 'dart:ui_web' as ui_web;
import '../config/rutube_web_config.dart';

/// Default web player configuration
const defaultWebConfig = RutubeWebConfig();

/// Web video player for Rutube using HTML5 iframe
///
/// This file is only used on web platforms. On other platforms,
/// [RutubeWeb] from `rutube_web_stub.dart` is used instead.
class RutubeWeb extends StatefulWidget {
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
  State<RutubeWeb> createState() => _RutubeWebState();
}

class _RutubeWebState extends State<RutubeWeb> {
  late String viewType;

  @override
  void initState() {
    super.initState();
    _registerIframe();
  }

  @override
  void didUpdateWidget(covariant RutubeWeb oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoUrl != widget.videoUrl) {
      _registerIframe();
    }
  }

  void _registerIframe() {
    viewType = 'rutube_iframe_${DateTime.now().millisecondsSinceEpoch}';

    if (kIsWeb || kIsWasm) {
      ui_web.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
        final iframe = web.HTMLIFrameElement()
          ..src = widget.videoUrl
          ..style.border = 'none'
          ..style.width = '100%'
          ..style.height = '100%'
          ..allowFullscreen = true
          ..allow = 'autoplay; fullscreen; encrypted-media';
        return iframe;
      });
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: widget.aspectRatio,
      child: HtmlElementView(
        viewType: viewType,
        creationParams: widget.config.creationParams,
        hitTestBehavior: widget.config.hitTestBehavior,
      ),
    );
  }
}
