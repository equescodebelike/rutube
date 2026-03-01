import 'package:flutter/foundation.dart';

/// Checks if the URL is a Rutube video URL
bool isRutubeUrl(String url) {
  return url.contains('rutube.ru');
}

/// Builds the embed URL for Rutube player with autoplay and custom skin
String buildEmbedUrl(String baseUrl) {
  final hasQueryParams = baseUrl.contains('?');
  final separator = hasQueryParams ? '&' : '?';
  return '$baseUrl${separator}skinColor=e53935&autoplay=1&app=1';
}

/// Parses Rutube video URLs for embedded player
///
/// Handles:
/// - Regular public videos: `rutube.ru/video/{id}/`
/// - Private videos: `rutube.ru/video/private/{id}/?p={password}`
/// - Already embed URLs: `rutube.ru/play/embed/{id}/`
String parseRutubeUrl(String url) {
  final uri = Uri.parse(url);

  // Already embed URL
  if (url.contains('rutube.ru/play/embed/')) {
    return url;
  }

  // Private video: /video/private/{id}/
  final privateIndex = uri.pathSegments.indexOf('private');
  if (privateIndex != -1 && privateIndex + 1 < uri.pathSegments.length) {
    final videoId = uri.pathSegments[privateIndex + 1];
    final password = uri.queryParameters['p'];
    return 'https://rutube.ru/play/embed/private/$videoId/${password != null ? '?p=$password' : ''}';
  }

  // Regular public video: /video/{id}/
  final videoIndex = uri.pathSegments.indexOf('video');
  if (videoIndex != -1 && videoIndex + 1 < uri.pathSegments.length) {
    final videoId = uri.pathSegments[videoIndex + 1];
    return 'https://rutube.ru/play/embed/$videoId/';
  }

  return url;
}
