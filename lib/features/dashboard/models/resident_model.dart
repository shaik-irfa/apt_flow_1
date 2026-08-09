/// Data model representing a resident entry.
class ResidentModel {
  final String flatNumber;
  final String name;

  const ResidentModel({
    required this.flatNumber,
    required this.name,
  });

  String get displayName => '#$flatNumber - $name';

  static const List<ResidentModel> defaultResidents = <ResidentModel>[
    ResidentModel(flatNumber: '101', name: 'Anil Kumar K'),
    ResidentModel(flatNumber: '102', name: 'Usha Rani P'),
    ResidentModel(flatNumber: '201', name: 'Nagaraju E'),
    ResidentModel(flatNumber: '202', name: 'Sushmitha Goud'),
    ResidentModel(flatNumber: '301', name: 'Gopala Krishna A'),
    ResidentModel(flatNumber: '302', name: 'Erra Naidu K'),
    ResidentModel(flatNumber: '401', name: 'Srinivas Choudary'),
  ];
}
