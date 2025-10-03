import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sizer/sizer.dart';

import '../lib/widgets/video_player_widget.dart';

void main() {
  group('Video Player Widget Tests', () {
    testWidgets('VideoPlayerWidget initializes correctly', (WidgetTester tester) async {
      // Build our widget
      await tester.pumpWidget(
        Sizer(
          builder: (context, orientation, deviceType) {
            return MaterialApp(
              home: Scaffold(
                body: VideoPlayerWidget(
                  assetPath: 'assets/videos/cpr_emergency_response.webm',
                  title: 'Test Video',
                  description: 'Test video description',
                ),
              ),
            );
          },
        ),
      );

      // Verify that the widget builds without throwing an exception
      expect(find.byType(VideoPlayerWidget), findsOneWidget);
      expect(find.text('Test Video'), findsOneWidget);
      expect(find.text('First Aid Video Guide'), findsOneWidget);
    });

    testWidgets('VideoPlayerWidget displays loading state initially', (WidgetTester tester) async {
      await tester.pumpWidget(
        Sizer(
          builder: (context, orientation, deviceType) {
            return MaterialApp(
              home: Scaffold(
                body: VideoPlayerWidget(
                  assetPath: 'assets/videos/burn_treatment.webm',
                  title: 'Burn Treatment',
                  description: 'Test burn treatment video',
                ),
              ),
            );
          },
        ),
      );

      // Should show loading indicator initially
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Loading Video...'), findsOneWidget);
    });

    testWidgets('VideoPlayerWidget has close button', (WidgetTester tester) async {
      await tester.pumpWidget(
        Sizer(
          builder: (context, orientation, deviceType) {
            return MaterialApp(
              home: Scaffold(
                body: VideoPlayerWidget(
                  assetPath: 'assets/videos/cut_treatment.webm',
                  title: 'Cut Treatment',
                  description: 'Test cut treatment video',
                ),
              ),
            );
          },
        ),
      );

      // Verify close button exists
      expect(find.byIcon(Icons.close), findsOneWidget);
    });
  });
}