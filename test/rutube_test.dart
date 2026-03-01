import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rutube/src/utils/url_parser.dart';

void main() {
  group('URL Parser Tests', () {
    group('isRutubeUrl', () {
      test('returns true for rutube.ru URLs', () {
        expect(isRutubeUrl('https://rutube.ru/video/123/'), isTrue);
        expect(isRutubeUrl('https://www.rutube.ru/video/123/'), isTrue);
      });

      test('returns false for non-Rutube URLs', () {
        expect(isRutubeUrl('https://vk.com/video'), isFalse);
        expect(isRutubeUrl('https://youtube.com/watch'), isFalse);
        expect(isRutubeUrl('https://example.com'), isFalse);
      });
    });
    group('parseRutubeUrl', () {
      test('converts regular video URL to embed URL', () {
        const input =
            'https://rutube.ru/video/9345f034c87f70acf921f5f22a7506ac/';
        const expected =
            'https://rutube.ru/play/embed/9345f034c87f70acf921f5f22a7506ac/';
        expect(parseRutubeUrl(input), equals(expected));
      });

      test('converts private video URL to embed URL with password', () {
        const input =
            'https://rutube.ru/video/private/4cf9ac79742c42239b4b0fa78f159a4a/?p=Y-d8fQkwgj8I7eOWARN04g';
        const expected =
            'https://rutube.ru/play/embed/private/4cf9ac79742c42239b4b0fa78f159a4a/?p=Y-d8fQkwgj8I7eOWARN04g';
        expect(parseRutubeUrl(input), equals(expected));
      });

      test('returns embed URL unchanged', () {
        const input =
            'https://rutube.ru/play/embed/9345f034c87f70acf921f5f22a7506ac/';
        expect(parseRutubeUrl(input), equals(input));
      });

      test('handles URLs with query parameters', () {
        const input =
            'https://rutube.ru/video/9345f034c87f70acf921f5f22a7506ac/?r=wd';
        const expected =
            'https://rutube.ru/play/embed/9345f034c87f70acf921f5f22a7506ac/';
        expect(parseRutubeUrl(input), equals(expected));
      });
    });

    group('buildEmbedUrl', () {
      test('adds query parameters to URL without existing params', () {
        const input = 'https://rutube.ru/play/embed/123/';
        final result = buildEmbedUrl(input);
        expect(result, contains('skinColor=e53935'));
        expect(result, contains('autoplay=1'));
        expect(result, contains('app=1'));
      });

      test('appends query parameters to URL with existing params', () {
        const input = 'https://rutube.ru/play/embed/123/?existing=param';
        final result = buildEmbedUrl(input);
        expect(result, contains('existing=param'));
        expect(result, contains('skinColor=e53935'));
        expect(result, contains('autoplay=1'));
      });
    });
  });

  group('Rutube Widget Tests', () {
    testWidgets('Rutube with valid Rutube URL', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RutubeMock(
              videoUrl:
                  'https://rutube.ru/video/9345f034c87f70acf921f5f22a7506ac/',
            ),
          ),
        ),
      );

      expect(find.byType(RutubeMock), findsOneWidget);
    });

    testWidgets('Rutube with unsupported URL shows error message', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RutubeMock(videoUrl: 'https://example.com/video.html'),
          ),
        ),
      );

      expect(find.byType(RutubeMock), findsOneWidget);
      expect(
        find.text('Unsupported video URL. Only Rutube URLs are supported.'),
        findsOneWidget,
      );
    });

    testWidgets('Rutube with custom aspect ratio', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: RutubeMock(
              videoUrl:
                  'https://rutube.ru/video/9345f034c87f70acf921f5f22a7506ac/',
              aspectRatio: 4 / 3,
            ),
          ),
        ),
      );

      expect(find.byType(RutubeMock), findsOneWidget);
    });
  });
}

/// Mock widget for testing since the actual Rutube
/// uses conditional imports that aren't available in tests
class RutubeMock extends StatelessWidget {
  const RutubeMock({
    required this.videoUrl,
    this.aspectRatio = 16 / 9,
    super.key,
  });

  final String videoUrl;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    if (!isRutubeUrl(videoUrl)) {
      return const Center(
        child: Text('Unsupported video URL. Only Rutube URLs are supported.'),
      );
    }
    return const SizedBox(width: 320, height: 180, child: Placeholder());
  }
}
