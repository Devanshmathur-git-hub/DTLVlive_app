class BusinessModel {
  final String id;
  final String name;
  final String category;
  final String address;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final bool isVerified;

  const BusinessModel({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.isVerified,
  });

  factory BusinessModel.fromJson(Map<String, dynamic> json) {
    return BusinessModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      address: json['address']?.toString() ?? json['location']?.toString() ?? '',
      rating: ((json['rating'] ?? json['averageRating'] ?? 0) as num).toDouble(),
      reviewCount: (json['reviewCount'] ?? json['reviews'] ?? 0) as int,
      imageUrl: json['imageUrl']?.toString() ?? json['logo']?.toString() ?? '',
      isVerified: json['isVerified'] as bool? ?? json['verified'] as bool? ?? false,
    );
  }

  static List<BusinessModel> mockList() {
    return [
      const BusinessModel(id: '1', name: 'The Rustic Kitchen', category: 'Restaurant', address: '123 Main St', rating: 4.9, reviewCount: 312, imageUrl: '', isVerified: true),
      const BusinessModel(id: '2', name: 'Downtown Arts Gallery', category: 'Art & Culture', address: '456 Oak Ave', rating: 4.8, reviewCount: 198, imageUrl: '', isVerified: true),
      const BusinessModel(id: '3', name: 'Neon Lounge Club', category: 'Nightlife', address: '789 Elm St', rating: 4.7, reviewCount: 254, imageUrl: '', isVerified: false),
      const BusinessModel(id: '4', name: 'Luxe Boutique Store', category: 'Retail', address: '321 Pine Rd', rating: 4.6, reviewCount: 143, imageUrl: '', isVerified: true),
      const BusinessModel(id: '5', name: 'City Spa & Wellness', category: 'Services', address: '654 Cedar Ln', rating: 4.5, reviewCount: 89, imageUrl: '', isVerified: true),
      const BusinessModel(id: '6', name: 'River View Cafe', category: 'Restaurant', address: '987 Maple Dr', rating: 4.4, reviewCount: 67, imageUrl: '', isVerified: false),
    ];
  }
}
