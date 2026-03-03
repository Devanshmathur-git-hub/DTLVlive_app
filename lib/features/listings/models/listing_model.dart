class ListingModel {
  final String id;
  final String name;
  final String category;
  final String address;
  final String status;
  final String imageUrl;
  final double rating;

  const ListingModel({
    required this.id,
    required this.name,
    required this.category,
    required this.address,
    required this.status,
    required this.imageUrl,
    required this.rating,
  });

  factory ListingModel.fromJson(Map<String, dynamic> json) {
    return ListingModel(
      id: json['_id']?.toString() ?? json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? json['title']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      address: json['address']?.toString() ?? json['location']?.toString() ?? '',
      status: json['status']?.toString() ?? 'active',
      imageUrl: json['imageUrl']?.toString() ??
          json['image']?.toString() ??
          json['thumbnail']?.toString() ??
          '',
      rating: ((json['rating'] ?? json['averageRating'] ?? 0) as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'address': address,
      'status': status,
      'imageUrl': imageUrl,
      'rating': rating,
    };
  }

  static List<ListingModel> mockList() {
    return [
      const ListingModel(id: '1', name: 'The Rustic Kitchen', category: 'Restaurant', address: '123 Main St', status: 'active', imageUrl: '', rating: 4.9),
      const ListingModel(id: '2', name: 'Downtown Arts Gallery', category: 'Art & Culture', address: '456 Oak Ave', status: 'active', imageUrl: '', rating: 4.8),
      const ListingModel(id: '3', name: 'Neon Lounge Club', category: 'Nightlife', address: '789 Elm St', status: 'active', imageUrl: '', rating: 4.7),
      const ListingModel(id: '4', name: 'Luxe Boutique Store', category: 'Retail', address: '321 Pine Rd', status: 'active', imageUrl: '', rating: 4.6),
      const ListingModel(id: '5', name: 'City Spa & Wellness', category: 'Services', address: '654 Cedar Ln', status: 'inactive', imageUrl: '', rating: 4.5),
      const ListingModel(id: '6', name: 'River View Cafe', category: 'Restaurant', address: '987 Maple Dr', status: 'active', imageUrl: '', rating: 4.4),
      const ListingModel(id: '7', name: 'Tech Gadget Hub', category: 'Retail', address: '147 Birch Ct', status: 'active', imageUrl: '', rating: 4.3),
      const ListingModel(id: '8', name: 'Jazz & Blues Bar', category: 'Nightlife', address: '258 Walnut Ave', status: 'active', imageUrl: '', rating: 4.2),
    ];
  }
}
