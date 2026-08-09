/// Data model representing a vendor.
class VendorModel {
  final String id;
  final String name;
  final String profession;
  final String mobileNumber;
  final String whatsappNumber;
  final String category;

  const VendorModel({
    required this.id,
    required this.name,
    required this.profession,
    this.mobileNumber = '+91, 900 123 4567',
    this.whatsappNumber = '+91, 900 123 4567',
    required this.category,
  });

  static const List<VendorModel> defaultVendors = <VendorModel>[
    VendorModel(
      id: '1',
      name: 'Sathyam Bakula',
      profession: 'Carpenter',
      category: 'Carpenter',
    ),
    VendorModel(
      id: '2',
      name: 'Pava Tej Arigepalli',
      profession: 'Electrician',
      category: 'Electrician',
    ),
    VendorModel(
      id: '3',
      name: 'Mohd. Imran Shaikh',
      profession: 'Plumber',
      category: 'Plumber',
    ),
    VendorModel(
      id: '4',
      name: 'Fatima Begum',
      profession: 'House Maid',
      category: 'House Maid',
    ),
    VendorModel(
      id: '5',
      name: 'Joseph Varghese',
      profession: 'Painting Contractor',
      category: 'Painting Contractor',
    ),
    VendorModel(
      id: '6',
      name: 'Anil Kumar Das',
      profession: 'Civil Work Contractor',
      category: 'Civil Work Contractor',
    ),
  ];
}
