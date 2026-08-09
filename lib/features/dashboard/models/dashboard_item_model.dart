import 'package:flutter/material.dart';

/// Data model representing a grid item tile on the Dashboard.
class DashboardItemModel {
  final String title;
  final IconData icon;
  final String? routePath;

  const DashboardItemModel({
    required this.title,
    required this.icon,
    this.routePath,
  });

  /// Apartment / Association Grid Items
  static const List<DashboardItemModel> associationItems = <DashboardItemModel>[
    DashboardItemModel(
      title: 'Residents',
      icon: Icons.people_outline,
      routePath: '/residents',
    ),
    DashboardItemModel(
      title: 'Notice Board',
      icon: Icons.campaign_outlined,
      routePath: '/notices',
    ),
    DashboardItemModel(
      title: 'Bills & Acc.',
      icon: Icons.price_change_outlined,
    ),
    DashboardItemModel(
      title: 'Complaints',
      icon: Icons.thumbs_up_down_outlined,
      routePath: '/complaints',
    ),
    DashboardItemModel(
      title: 'Planner',
      icon: Icons.event_available_outlined,
    ),
    DashboardItemModel(
      title: 'Vendors',
      icon: Icons.engineering_outlined,
      routePath: '/vendors',
    ),
    DashboardItemModel(
      title: 'MoM\'s',
      icon: Icons.groups_outlined,
      routePath: '/mom',
    ),
    DashboardItemModel(
      title: 'More',
      icon: Icons.more_horiz_outlined,
    ),
  ];

  /// My Flat Grid Items
  static const List<DashboardItemModel> myFlatItems = <DashboardItemModel>[
    DashboardItemModel(
      title: 'Details',
      icon: Icons.assignment_outlined,
    ),
    DashboardItemModel(
      title: 'Tenant',
      icon: Icons.assignment_ind_outlined,
    ),
    DashboardItemModel(
      title: 'Repairs',
      icon: Icons.build_outlined,
    ),
    DashboardItemModel(
      title: 'More',
      icon: Icons.more_horiz_outlined,
    ),
  ];

  /// Entertainment & Utilities Grid Items
  static const List<DashboardItemModel> entertainmentItems = <DashboardItemModel>[
    DashboardItemModel(
      title: 'Schools',
      icon: Icons.school_outlined,
    ),
    DashboardItemModel(
      title: 'Malls',
      icon: Icons.shopping_bag_outlined,
    ),
    DashboardItemModel(
      title: 'Short News',
      icon: Icons.newspaper_outlined,
    ),
    DashboardItemModel(
      title: 'More',
      icon: Icons.more_horiz_outlined,
    ),
  ];
}
