import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:sizer/sizer.dart';
import '../widgets/video_player_widget.dart';

/// Test screen to verify video player functionality on both web and mobile
class VideoTestDemoScreen extends StatelessWidget {
  const VideoTestDemoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cross-Platform Video Test'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(4.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Platform Indicator
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: kIsWeb ? Colors.blue.withValues(alpha: 0.1) : Colors.green.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: kIsWeb ? Colors.blue : Colors.green,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    kIsWeb ? Icons.web : Icons.phone_android,
                    color: kIsWeb ? Colors.blue : Colors.green,
                    size: 6.w,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Running on: ${kIsWeb ? "Web Browser" : "Mobile Device"}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: kIsWeb ? Colors.blue : Colors.green,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 3.h),

            Text(
              'Test Videos Available:',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 2.h),

            // Test Video Cards
            _buildVideoTestCard(
              context,
              'CPR Emergency Response',
              'Learn proper CPR techniques for emergency situations including disasters.',
              'assets/videos/cpr_emergency_response.webm',
              Icons.favorite,
              Colors.red,
            ),

            _buildVideoTestCard(
              context,
              'Burn Treatment',
              'Essential burn treatment tips and cooling techniques.',
              'assets/videos/burn_treatment.webm',
              Icons.local_fire_department,
              Colors.orange,
            ),

            _buildVideoTestCard(
              context,
              'Wound Care & Bleeding Control',
              'Essential wound care and bleeding control techniques.',
              'assets/videos/wound_care_bleeding.webm',
              Icons.healing,
              Colors.purple,
            ),

            _buildVideoTestCard(
              context,
              'Head-to-Toe Assessment',
              'Comprehensive clinical assessment guide for emergency situations.',
              'assets/videos/head_to_toe_assessment.webm',
              Icons.personal_injury,
              Colors.teal,
            ),

            SizedBox(height: 3.h),

            // Platform-specific features info
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Platform-Specific Features:',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  if (kIsWeb) ...[
                    Text('✅ FittedBox video rendering for responsive scaling'),
                    Text('✅ Smaller controls optimized for mouse interaction'),
                    Text('✅ Web-specific error handling'),
                    Text('✅ Reduced padding for desktop screens'),
                  ] else ...[
                    Text('✅ AspectRatio video rendering for mobile scaling'),
                    Text('✅ Larger touch targets for finger navigation'),
                    Text('✅ Mobile-specific error handling'),
                    Text('✅ Standard mobile UI sizing'),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoTestCard(
    BuildContext context,
    String title,
    String description,
    String assetPath,
    IconData icon,
    Color color,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 6.w,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                  builder: (context) => VideoPlayerWidget(
                    assetPath: assetPath,
                    title: title,
                    description: description,
                  ),
                );
              },
              icon: Icon(Icons.play_circle_fill, size: 5.w),
              label: Text(
                'Test Video Player',
                style: TextStyle(fontSize: 14.sp),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(vertical: 2.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}