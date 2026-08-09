import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../models/notice_model.dart';
import 'widgets/notice_tile.dart';

/// Notice Board list screen matching Figma design.
class NoticesScreen extends StatelessWidget {
  final List<NoticeModel> notices;

  const NoticesScreen({
    super.key,
    this.notices = NoticeModel.defaultNotices,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      bottomNavigationBar: const AppBottomNavigation(),
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.chevron_left,
            color: AppColors.brandBlueEnd,
            size: 30,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'Notice Board',
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.brandBlueEnd,
          ),
        ),
        centerTitle: false,
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: IconButton(
              icon: const Icon(
                Icons.add_circle_outline,
                color: AppColors.brandBlueStart,
                size: 28,
              ),
              onPressed: () {
                context.push('/add-notice');
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: notices.length,
        itemBuilder: (BuildContext context, int index) {
          final NoticeModel notice = notices[index];
          return NoticeTile(
            notice: notice,
            onTap: () {
              context.push('/notice-detail', extra: notice);
            },
          );
        },
      ),
    );
  }
}
