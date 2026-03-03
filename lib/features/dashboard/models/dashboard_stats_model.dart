class DashboardStats {
  final int totalListings;
  final double totalViews;
  final int activeBusinesses;
  final int totalReviews;
  final List<CategoryStat> listingsByCategory;
  final List<TopBusiness> topBusinesses;

  const DashboardStats({
    required this.totalListings,
    required this.totalViews,
    required this.activeBusinesses,
    required this.totalReviews,
    required this.listingsByCategory,
    required this.topBusinesses,
  });

  factory DashboardStats.fromJson(Map<String, dynamic> json) {
    final data = json['data'] ?? json;
    return DashboardStats(
      totalListings: (data['totalListings'] ?? 0) as int,
      totalViews: ((data['totalViews'] ?? 0) as num).toDouble(),
      activeBusinesses: (data['activeBusinesses'] ?? 0) as int,
      totalReviews: (data['totalReviews'] ?? 0) as int,
      listingsByCategory: (data['listingsByCategory'] as List? ?? [])
          .map((e) => CategoryStat.fromJson(e as Map<String, dynamic>))
          .toList(),
      topBusinesses: (data['topBusinesses'] as List? ?? [])
          .map((e) => TopBusiness.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  factory DashboardStats.mock() {
    return const DashboardStats(
      totalListings: 12847,
      totalViews: 284300,
      activeBusinesses: 892,
      totalReviews: 45,
      listingsByCategory: [
        CategoryStat(name: 'Restaurants', count: 422),
        CategoryStat(name: 'Retail', count: 342),
        CategoryStat(name: 'Entertainment', count: 128),
        CategoryStat(name: 'Art & Culture', count: 87),
        CategoryStat(name: 'Nightlife', count: 64),
        CategoryStat(name: 'Services', count: 45),
      ],
      topBusinesses: [
        TopBusiness(name: 'The Rustic Kitchen', category: 'Restaurant', rating: 4.9, reviewCount: 312),
        TopBusiness(name: 'Downtown Arts Gallery', category: 'Art & Culture', rating: 4.8, reviewCount: 198),
        TopBusiness(name: 'Neon Lounge Club', category: 'Nightlife', rating: 4.7, reviewCount: 254),
        TopBusiness(name: 'Luxe Boutique Store', category: 'Retail', rating: 4.6, reviewCount: 143),
        TopBusiness(name: 'City Spa & Wellness', category: 'Services', rating: 4.5, reviewCount: 89),
      ],
    );
  }
}

class CategoryStat {
  final String name;
  final int count;

  const CategoryStat({required this.name, required this.count});

  factory CategoryStat.fromJson(Map<String, dynamic> json) {
    return CategoryStat(
      name: json['name']?.toString() ?? json['category']?.toString() ?? '',
      count: (json['count'] ?? json['total'] ?? 0) as int,
    );
  }
}

class TopBusiness {
  final String name;
  final String category;
  final double rating;
  final int reviewCount;

  const TopBusiness({
    required this.name,
    required this.category,
    required this.rating,
    required this.reviewCount,
  });

  factory TopBusiness.fromJson(Map<String, dynamic> json) {
    return TopBusiness(
      name: json['name']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      rating: ((json['rating'] ?? 0) as num).toDouble(),
      reviewCount: (json['reviewCount'] ?? json['reviews'] ?? 0) as int,
    );
  }
}
