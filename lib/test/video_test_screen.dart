import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../widgets/video_player_widget.dart';

class VideoTestScreen extends StatelessWidget {
  const VideoTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Video Player Test'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Test Video Player Functionality',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4.h),
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => VideoPlayerWidget(
                    assetPath: 'assets/videos/cpr_emergency_response.webm',
                    title: 'CPR Emergency Response',
                    description: 'Learn proper CPR techniques for emergency situations including disasters.',
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              ),
              child: Text(
                'Test CPR Video',
                style: TextStyle(fontSize: 16.sp),
              ),
            ),
            SizedBox(height: 2.h),
            ElevatedButton(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => VideoPlayerWidget(
                    assetPath: 'assets/videos/burn_treatment.webm',
                    title: 'Burn Treatment',
                    description: 'Essential burn treatment tips and cooling techniques.',
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              ),
              child: Text(
                'Test Burn Treatment Video',
                style: TextStyle(fontSize: 16.sp),
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              'Available Test Videos:',
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),
            Container(
              padding: EdgeInsets.all(4.w),
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('• cpr_emergency_response.webm'),
                  Text('• burn_treatment.webm'),
                  Text('• cut_treatment.webm'),
                  Text('• fracture_stabilization.webm'),
                  Text('• head_to_toe_assessment.webm'),
                  Text('• jaw_injury_bandage.webm'),
                  Text('• shock_treatment.webm'),
                  Text('• wound_care_bleeding.webm'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}