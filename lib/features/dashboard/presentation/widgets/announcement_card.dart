import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../models/announcement_model.dart';

/// Auto-sliding announcement card carousel widget matching Dashboard Figma design.
class AnnouncementCard extends StatefulWidget {
  final List<AnnouncementModel> announcements;

  const AnnouncementCard({
    super.key,
    this.announcements = AnnouncementModel.defaultAnnouncements,
  });

  @override
  State<AnnouncementCard> createState() => _AnnouncementCardState();
}

class _AnnouncementCardState extends State<AnnouncementCard> {
  late final PageController _pageController;
  Timer? _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer = Timer.periodic(const Duration(seconds: 3), (Timer timer) {
      if (widget.announcements.isEmpty || !mounted) return;
      final int nextIndex = (_currentIndex + 1) % widget.announcements.length;
      _pageController.animateToPage(
        nextIndex,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.announcements.isEmpty) return const SizedBox.shrink();

    return Column(
      children: <Widget>[
        // The Decorated Announcement Card Container
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 20.0),
          decoration: BoxDecoration(
            color: const Color(0xFFF2FAFF), // Exact Figma background #F2FAFF
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: const Color(0xFFB0DBEA), // Exact Figma border #B0DBEA
              width: 1.0,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            child: SizedBox(
              height: 70,
              child: PageView.builder(
                controller: _pageController,
                itemCount: widget.announcements.length,
                onPageChanged: (int index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (BuildContext context, int index) {
                  final AnnouncementModel current = widget.announcements[index];
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      // Circular Megaphone Icon Container
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: AppColors.brandDarkBlue,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          current.icon,
                          color: Colors.white,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Announcement Text Body
                      Expanded(
                        child: Text(
                          current.text,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: const Color(0xFF001723), // Dark text #001723
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Horizontal Page Indicators (rendered OUTSIDE the card box)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List<Widget>.generate(widget.announcements.length, (int index) {
            final bool isActive = index == _currentIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 4,
              width: 24,
              decoration: BoxDecoration(
                color: isActive
                    ? AppColors.brandDarkBlue // Active: #001E75
                    : const Color(0xFFE0F2FE), // Inactive: #E0F2FE
                borderRadius: BorderRadius.circular(2),
              ),
            );
          }),
        ),
      ],
    );
  }
}
