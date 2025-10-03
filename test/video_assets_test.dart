import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';

void main() {
  // Initialize the test environment
  TestWidgetsFlutterBinding.ensureInitialized();
  
  group('Video Assets Test', () {
    test('Video files exist in assets', () async {
      final expectedVideos = [
        'assets/videos/burn_treatment.webm',
        'assets/videos/cpr_emergency_response.webm', 
        'assets/videos/cut_treatment.webm',
        'assets/videos/fracture_stabilization.webm',
        'assets/videos/head_to_toe_assessment.webm',
        'assets/videos/jaw_injury_bandage.webm',
        'assets/videos/shock_treatment.webm',
        'assets/videos/wound_care_bleeding.webm',
      ];

      for (String videoPath in expectedVideos) {
        bool assetExists = false;
        try {
          // Try to load the asset
          await rootBundle.load(videoPath);
          assetExists = true;
          print('✅ Found: $videoPath');
        } catch (e) {
          print('❌ Missing: $videoPath - Error: $e');
        }
        
        expect(assetExists, true, reason: 'Video asset should exist: $videoPath');
      }
    });

    test('Sample video path validation', () {
      const sampleVideoPath = 'assets/videos/cpr_emergency_response.webm';
      
      // Test path structure
      expect(sampleVideoPath.startsWith('assets/videos/'), true);
      expect(sampleVideoPath.endsWith('.webm'), true);
      expect(sampleVideoPath.contains('cpr_emergency_response'), true);
    });
  });
}