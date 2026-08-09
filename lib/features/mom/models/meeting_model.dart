/// Data model representing a Minutes of Meeting entry.
class MeetingModel {
  final String id;
  final String title;
  final String date;
  final String time;
  final List<String> discussionPoints;
  final List<String> attendees;

  const MeetingModel({
    required this.id,
    required this.title,
    required this.date,
    required this.time,
    required this.discussionPoints,
    required this.attendees,
  });

  static const List<MeetingModel> defaultMeetings = <MeetingModel>[
    MeetingModel(
      id: '1',
      title: 'Monthly Maintenance Review',
      date: '05 Aug 2026',
      time: '06:30 PM – 07:35 PM',
      discussionPoints: <String>[
        'Review previous month\'s maintenance expenses.',
        'Discuss pending resident complaints.',
        'Approve upcoming repair work.',
        'Share payment collection status.',
        'Schedule next committee meeting.',
      ],
      attendees: <String>[
        'Anil Siva Kumar (101)',
        'Nagaraju (201)',
        'Srinivas Rao (401)',
        'Usha Rani (102)',
      ],
    ),
    MeetingModel(
      id: '2',
      title: 'Security & Safety Committee Meeting',
      date: '08 Aug 2026',
      time: '07:00 PM – 07:30 PM',
      discussionPoints: <String>[
        'Review visitor log registration policy.',
        'Audit main gate security CCTV footage.',
        'Approve additional security guard hiring.',
      ],
      attendees: <String>[
        'Nagaraju (201)',
        'Srinivas Rao (401)',
      ],
    ),
    MeetingModel(
      id: '3',
      title: 'Water Supply & Utilities Review',
      date: '12 Aug 2026',
      time: '05:30 PM – 05:35 PM',
      discussionPoints: <String>[
        'Review water meter reading summaries.',
        'Approve underground tank cleaning schedule.',
      ],
      attendees: <String>[
        'Anil Siva Kumar (101)',
        'Usha Rani (102)',
      ],
    ),
    MeetingModel(
      id: '4',
      title: 'Festival Celebration Planning',
      date: '18 Aug 2026',
      time: '06:00 PM – 06:05 PM',
      discussionPoints: <String>[
        'Form cultural event sub-committee.',
        'Approve festival decoration budget.',
      ],
      attendees: <String>[
        'Suvarna Reddy (101)',
        'Sushmitha Goud (202)',
      ],
    ),
    MeetingModel(
      id: '5',
      title: 'Annual General Body Meeting',
      date: '25 Aug 2026',
      time: '07:30 PM – 07:35 PM',
      discussionPoints: <String>[
        'Present audited annual financial report.',
        'Elect new management committee members.',
      ],
      attendees: <String>[
        'All Association Members',
      ],
    ),
  ];
}
