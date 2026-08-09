/// Data model representing a complaint entry.
class ComplaintModel {
  final String id;
  final String title;
  final String category;
  final String date;
  final String description;
  final String status;

  const ComplaintModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.description,
    required this.status,
  });

  static const List<ComplaintModel> defaultComplaints = <ComplaintModel>[
    ComplaintModel(
      id: 'CMP-2026-001',
      title: 'Water Leakage in Bathroom',
      category: 'Plumbing',
      date: '05 Aug 2026',
      description:
          'Water has been leaking continuously from the bathroom ceiling since yesterday. The issue is affecting the walls and requires immediate attention.',
      status: 'In Progress',
    ),
    ComplaintModel(
      id: 'CMP-2026-002',
      title: 'Corridor Light Not Working',
      category: 'Electrical',
      date: '04 Aug 2026',
      description:
          'The main corridor lights on the 2nd floor are flickering and turned off completely.',
      status: 'Open',
    ),
    ComplaintModel(
      id: 'CMP-2026-003',
      title: 'Garbage Not Collected',
      category: 'Housekeeping',
      date: '03 Aug 2026',
      description:
          'Waste collection bin outside door 101 was not emptied today during regular morning hours.',
      status: 'Assigned',
    ),
    ComplaintModel(
      id: 'CMP-2026-004',
      title: 'Unauthorized Vehicle Parking',
      category: 'Security',
      date: '02 Aug 2026',
      description:
          'An unregistered car has been parked in reserved slot #101 without authorization.',
      status: 'Resolved',
    ),
    ComplaintModel(
      id: 'CMP-2026-005',
      title: 'Gym Air Conditioning Issue',
      category: 'Amenities',
      date: '01 Aug 2026',
      description:
          'The air conditioning unit in the clubhouse gym is not cooling properly.',
      status: 'Closed',
    ),
  ];
}
