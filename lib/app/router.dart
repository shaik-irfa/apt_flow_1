import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/login_screen.dart';
import '../features/auth/presentation/otp_screen.dart';
import '../features/complaints/models/complaint_model.dart';
import '../features/complaints/presentation/add_complaint_screen.dart';
import '../features/complaints/presentation/complaint_detail_screen.dart';
import '../features/complaints/presentation/complaints_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/dashboard/presentation/residents_screen.dart';
import '../features/mom/models/meeting_model.dart';
import '../features/mom/presentation/add_mom_screen.dart';
import '../features/mom/presentation/mom_detail_screen.dart';
import '../features/mom/presentation/mom_screen.dart';
import '../features/notices/models/notice_model.dart';
import '../features/notices/presentation/notice_detail_screen.dart';
import '../features/notices/presentation/notices_screen.dart';
import '../features/notices/presentation/add_notice_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/profile/presentation/profile_screen.dart';
import '../features/splash/splash_screen.dart';
import '../features/vendors/models/vendor_model.dart';
import '../features/vendors/presentation/add_edit_vendor_screen.dart';
import '../features/vendors/presentation/vendors_screen.dart';

/// Centralized application router configuration powered by GoRouter.
final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: '/onboarding',
      builder: (BuildContext context, GoRouterState state) {
        return const OnboardingScreen();
      },
    ),
    GoRoute(
      path: '/login',
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
    ),
    GoRoute(
      path: '/otp',
      builder: (BuildContext context, GoRouterState state) {
        final String? phoneNumber = state.extra as String?;
        return OtpScreen(phoneNumber: phoneNumber);
      },
    ),
    GoRoute(
      path: '/dashboard',
      builder: (BuildContext context, GoRouterState state) {
        return const DashboardScreen();
      },
    ),
    GoRoute(
      path: '/residents',
      builder: (BuildContext context, GoRouterState state) {
        return const ResidentsScreen();
      },
    ),
    GoRoute(
      path: '/notices',
      builder: (BuildContext context, GoRouterState state) {
        return const NoticesScreen();
      },
    ),
    GoRoute(
      path: '/notice-detail',
      builder: (BuildContext context, GoRouterState state) {
        final NoticeModel notice = (state.extra as NoticeModel?) ??
            NoticeModel.defaultNotices.first;
        return NoticeDetailScreen(notice: notice);
      },
    ),
    GoRoute(
      path: '/add-notice',
      builder: (BuildContext context, GoRouterState state) {
        return const AddNoticeScreen();
      },
    ),
    GoRoute(
      path: '/complaints',
      builder: (BuildContext context, GoRouterState state) {
        return const ComplaintsScreen();
      },
    ),
    GoRoute(
      path: '/complaint-detail',
      builder: (BuildContext context, GoRouterState state) {
        final ComplaintModel complaint = (state.extra as ComplaintModel?) ??
            ComplaintModel.defaultComplaints.first;
        return ComplaintDetailScreen(complaint: complaint);
      },
    ),
    GoRoute(
      path: '/add-complaint',
      builder: (BuildContext context, GoRouterState state) {
        return const AddComplaintScreen();
      },
    ),
    GoRoute(
      path: '/vendors',
      builder: (BuildContext context, GoRouterState state) {
        return const VendorsScreen();
      },
    ),
    GoRoute(
      path: '/add-vendor',
      builder: (BuildContext context, GoRouterState state) {
        return const AddEditVendorScreen();
      },
    ),
    GoRoute(
      path: '/edit-vendor',
      builder: (BuildContext context, GoRouterState state) {
        final VendorModel? vendor = state.extra as VendorModel?;
        return AddEditVendorScreen(vendorToEdit: vendor);
      },
    ),
    GoRoute(
      path: '/mom',
      builder: (BuildContext context, GoRouterState state) {
        return const MomScreen();
      },
    ),
    GoRoute(
      path: '/mom-detail',
      builder: (BuildContext context, GoRouterState state) {
        final MeetingModel meeting = (state.extra as MeetingModel?) ??
            MeetingModel.defaultMeetings.first;
        return MomDetailScreen(meeting: meeting);
      },
    ),
    GoRoute(
      path: '/add-mom',
      builder: (BuildContext context, GoRouterState state) {
        return const AddMomScreen();
      },
    ),
    GoRoute(
      path: '/profile',
      builder: (BuildContext context, GoRouterState state) {
        return const ProfileScreen();
      },
    ),
  ],
);
