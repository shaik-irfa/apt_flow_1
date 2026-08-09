/// Data model representing a Notice Board item.
class NoticeModel {
  final String id;
  final String title;
  final String category;
  final String date;
  final String description;
  final String issuedBy;

  const NoticeModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.description,
    this.issuedBy = 'Apartment Maintenance Committee',
  });

  static const List<NoticeModel> defaultNotices = <NoticeModel>[
    NoticeModel(
      id: '1',
      title: 'Water Supply Interruption Due to Tank Cleaning',
      category: 'Maintenance',
      date: '05 Aug 2026',
      description:
          'Dear Residents,\n\nThe overhead and underground water tanks will be cleaned on Wednesday, 05 August 2026, from 9:00 AM to 2:00 PM. Water supply will be temporarily unavailable during this period.\n\nWe request all residents to store sufficient water in advance. We regret the inconvenience and appreciate your cooperation.',
      issuedBy: 'Apartment Maintenance Committee',
    ),
    NoticeModel(
      id: '2',
      title: 'Monthly Maintenance Fee Reminder',
      category: 'Finance',
      date: '01 Aug 2026',
      description:
          'Dear Residents,\n\nThis is a friendly reminder that the monthly maintenance fee for August 2026 is due by 10th August. Please ensure timely payment via UPI or net banking to avoid late fees.\n\nThank you for your prompt cooperation.',
      issuedBy: 'Association Finance Team',
    ),
    NoticeModel(
      id: '3',
      title: 'Independence Day Celebration',
      category: 'Events',
      date: '15 Aug 2026',
      description:
          'Dear Residents,\n\nJoin us for the 80th Independence Day Flag Hoisting ceremony at 8:30 AM in the Central Courtyard, followed by cultural performances and snacks for children.\n\nAll residents are warmly invited with family!',
      issuedBy: 'Cultural Events Committee',
    ),
    NoticeModel(
      id: '4',
      title: 'Parking Rule Compliance',
      category: 'Community',
      date: '03 Aug 2026',
      description:
          'Dear Residents,\n\nPlease park your vehicles strictly within designated slot numbers. Visitor vehicles must register at the main gate security before entering.\n\nYour adherence keeps our basement safe and orderly.',
      issuedBy: 'Security & Safety Team',
    ),
    NoticeModel(
      id: '5',
      title: 'Pest Control Service',
      category: 'Maintenance',
      date: '08 Aug 2026',
      description:
          'Dear Residents,\n\nGeneral pest control treatment for common areas, elevators, and corridors will take place this Saturday from 10:00 AM to 4:00 PM.\n\nIndividual flat treatments can be booked at discounted rates with security.',
      issuedBy: 'Apartment Maintenance Committee',
    ),
  ];
}
