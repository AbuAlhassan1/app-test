class Product {
  final String id;
  final String nameAr;
  final String nameEn;
  final String descriptionAr;
  final String descriptionEn;
  final double price;
  final double? originalPrice;
  final String category;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final bool isFeatured;
  final bool isNew;
  final Map<String, String>? specificationsAr;
  final Map<String, String>? specificationsEn;
  final int stock;

  Product({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.descriptionAr,
    required this.descriptionEn,
    required this.price,
    this.originalPrice,
    required this.category,
    required this.images,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isFeatured = false,
    this.isNew = false,
    this.specificationsAr,
    this.specificationsEn,
    this.stock = 0,
  });

  double? get discount {
    if (originalPrice != null && originalPrice! > price) {
      return ((originalPrice! - price) / originalPrice!) * 100;
    }
    return null;
  }

  bool get hasDiscount => discount != null;
  
  bool get isInStock => stock > 0;

  Product copyWith({
    String? id,
    String? nameAr,
    String? nameEn,
    String? descriptionAr,
    String? descriptionEn,
    double? price,
    double? originalPrice,
    String? category,
    List<String>? images,
    double? rating,
    int? reviewCount,
    bool? isFeatured,
    bool? isNew,
    Map<String, String>? specificationsAr,
    Map<String, String>? specificationsEn,
    int? stock,
  }) {
    return Product(
      id: id ?? this.id,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      descriptionAr: descriptionAr ?? this.descriptionAr,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      category: category ?? this.category,
      images: images ?? this.images,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isFeatured: isFeatured ?? this.isFeatured,
      isNew: isNew ?? this.isNew,
      specificationsAr: specificationsAr ?? this.specificationsAr,
      specificationsEn: specificationsEn ?? this.specificationsEn,
      stock: stock ?? this.stock,
    );
  }
}
