import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class QuickActionCardWidget extends StatefulWidget {
  final String title;
  final String iconName;
  final String statusText;
  final int activityCount;
  final Color? cardColor;
  final VoidCallback onTap;
  final List<Map<String, dynamic>>? contextualActions;

  const QuickActionCardWidget({
    super.key,
    required this.title,
    required this.iconName,
    required this.statusText,
    required this.activityCount,
    this.cardColor,
    required this.onTap,
    this.contextualActions,
  });

  @override
  State<QuickActionCardWidget> createState() => _QuickActionCardWidgetState();
}

class _QuickActionCardWidgetState extends State<QuickActionCardWidget> {
  bool _isPressed = false;

  void _showContextualMenu() {
    if (widget.contextualActions == null || widget.contextualActions!.isEmpty) {
      return;
    }
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Container(
            padding: EdgeInsets.all(4.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12.w,
                  height: 0.5.h,
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.outline,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(height: 3.h),
                Text(
                  widget.title,
                  style: AppTheme.lightTheme.textTheme.titleLarge,
                ),
                SizedBox(height: 2.h),
                // map the contextual actions into ListTiles
                ...widget.contextualActions!.map((action) {
                  final String actionTitle = action['title'] ?? '';
                  final String actionSubtitle = action['subtitle'] ?? '';
                  final dynamic actionIcon = action['icon'];
                  final dynamic actionOnTap = action['onTap'];

                  return ListTile(
                    leading: CustomIconWidget(
                      iconName: actionIcon ?? 'help',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 6.w,
                    ),
                    title: Text(actionTitle),
                    subtitle: actionSubtitle.isNotEmpty ? Text(actionSubtitle) : null,
                    onTap: () {
                      Navigator.of(context).pop();
                      try {
                        if (actionOnTap != null) {
                          if (actionOnTap is VoidCallback) {
                            actionOnTap();
                          } else if (actionOnTap is Function) {
                            actionOnTap();
                          }
                        }
                      } catch (_) {}
                    },
                  );
                }).toList(),
                SizedBox(height: 2.h),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onLongPress: _showContextualMenu,
      child: Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: widget.cardColor ?? AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: widget.cardColor != null
                    ? Colors.white.withOpacity(0.08)
                    : AppTheme.lightTheme.colorScheme.primary.withOpacity(0.06),
                borderRadius: BorderRadius.circular(12),
              ),
              child: CustomIconWidget(
                iconName: widget.iconName,
                color: widget.cardColor != null
                    ? Colors.white
                    : AppTheme.lightTheme.colorScheme.primary,
                size: 10.w,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.title,
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: widget.cardColor != null
                          ? Colors.white
                          : AppTheme.lightTheme.colorScheme.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    widget.statusText,
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: widget.cardColor != null
                          ? Colors.white.withOpacity(0.8)
                          : AppTheme.lightTheme.colorScheme.onSurface.withOpacity(0.7),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (widget.activityCount > 0) ...[
              SizedBox(width: 3.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.error,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  widget.activityCount > 99 ? '99+' : widget.activityCount.toString(),
                  style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
