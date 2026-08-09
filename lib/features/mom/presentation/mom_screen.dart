import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_bottom_navigation.dart';
import '../models/meeting_model.dart';
import 'widgets/meeting_tile.dart';

/// Minutes of Meeting list screen matching Figma design.
class MomScreen extends StatelessWidget {
  final List<MeetingModel> meetings;

  const MomScreen({
    super.key,
    this.meetings = MeetingModel.defaultMeetings,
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
          'Minutes of Meeting',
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
                context.push('/add-mom');
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: meetings.length,
        itemBuilder: (BuildContext context, int index) {
          final MeetingModel meeting = meetings[index];
          return MeetingTile(
            meeting: meeting,
            onTap: () {
              context.push('/mom-detail', extra: meeting);
            },
          );
        },
      ),
    );
  }
}
