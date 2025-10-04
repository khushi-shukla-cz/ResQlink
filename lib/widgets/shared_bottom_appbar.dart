import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SharedBottomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SharedBottomAppBar({Key? key}) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      color: AppTheme.primaryLight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('ResQlink', style: TextStyle(color: AppTheme.onPrimaryLight)),
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.help_outline, color: AppTheme.onPrimaryLight),
                  onPressed: () {},
                ),
                IconButton(
                  icon: Icon(Icons.info_outline, color: AppTheme.onPrimaryLight),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
