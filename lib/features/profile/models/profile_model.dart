/// Data model representing a family member.
class FamilyMemberModel {
  final String name;
  final String relation;

  const FamilyMemberModel({
    required this.name,
    required this.relation,
  });

  static const List<FamilyMemberModel> defaultFamily = <FamilyMemberModel>[
    FamilyMemberModel(name: 'Suvarna Reddy', relation: 'Wife (101)'),
    FamilyMemberModel(name: 'Kishore Reddy', relation: 'Son (101)'),
    FamilyMemberModel(name: 'Usha Rani', relation: 'Daughter (101)'),
    FamilyMemberModel(name: 'Gopala Krishna', relation: 'Father (101)'),
    FamilyMemberModel(name: 'Erra Naidu', relation: 'Brother (101)'),
    FamilyMemberModel(name: 'Srinivas Choudary', relation: 'Uncle (101)'),
  ];
}

/// Data model representing an emergency contact.
class EmergencyContactModel {
  final String name;
  final String relation;
  final String phoneNumber;

  const EmergencyContactModel({
    required this.name,
    required this.relation,
    this.phoneNumber = '+91, 900 123 4567',
  });

  static const List<EmergencyContactModel> defaultEmergency = <EmergencyContactModel>[
    EmergencyContactModel(name: 'Naresh Reddy', relation: 'Spouse (101)'),
    EmergencyContactModel(name: 'Suresh Reddy', relation: 'Brother (101)'),
    EmergencyContactModel(name: 'Ramesh Reddy', relation: 'Cousin (101)'),
  ];
}
