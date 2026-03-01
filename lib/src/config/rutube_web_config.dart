import 'package:flutter/rendering.dart';

/// Configuration for Rutube web player
class RutubeWebConfig {
  /// Creates configuration for Rutube web player.
  ///
  /// [hitTestBehavior] defaults to [PlatformViewHitTestBehavior.opaque].
  const RutubeWebConfig({
    this.hitTestBehavior = PlatformViewHitTestBehavior.opaque,
    this.creationParams,
  });

  /// The hit test behavior for the platform view.
  final PlatformViewHitTestBehavior hitTestBehavior;

  /// Creation params to pass to the platform view.
  final Object? creationParams;
}
