import '../../domain/entities/book_entity.dart';

class BookDto {
  final String id;
  final String sellerId;
  final String title;
  final String? description;
  final double price;
  final String? writer;
  final String? publisher;
  final String? isbn;
  final String? category;
  final String? condition;
  final String? language;
  final String? edition;
  final String? city;
  final String? locationText;
  final String? coverImageUrl;
  final List<String> uploadedImageUrls;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  const BookDto({
    required this.id,
    required this.sellerId,
    required this.title,
    this.description,
    required this.price,
    this.writer,
    this.publisher,
    this.isbn,
    this.category,
    this.condition,
    this.language,
    this.edition,
    this.city,
    this.locationText,
    this.coverImageUrl,
    this.uploadedImageUrls = const [],
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });

  factory BookDto.fromJson(Map<String, dynamic> json) {
    // Handle uploaded_image_urls - can be List, String, or null
    List<String> parseImageUrls(dynamic value) {
      if (value == null) return [];
      if (value is List) {
        return List<String>.from(value);
      }
      if (value is String && value.isNotEmpty) {
        // If it's a single string, treat it as a single-item list
        return [value];
      }
      return [];
    }

    return BookDto(
      id: json['id'] as String,
      sellerId: json['seller_id'] as String,
      title: json['title'] as String,
      description: json['description'] as String?,
      price: (json['price'] as num).toDouble(),
      writer: json['writer'] as String?,
      publisher: json['publisher'] as String?,
      isbn: json['isbn'] as String?,
      category: json['category'] as String?,
      condition: json['condition'] as String?,
      language: json['language'] as String?,
      edition: json['edition'] as String?,
      city: json['city'] as String?,
      locationText: json['location_text'] as String?,
      coverImageUrl: json['cover_image_url'] as String?,
      uploadedImageUrls: parseImageUrls(json['uploaded_image_urls']),
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: DateTime.parse(json['updated_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'seller_id': sellerId,
      'title': title,
      'description': description,
      'price': price,
      'writer': writer,
      'publisher': publisher,
      'isbn': isbn,
      'category': category,
      'condition': condition,
      'language': language,
      'edition': edition,
      'city': city,
      'location_text': locationText,
      'cover_image_url': coverImageUrl,
      'uploaded_image_urls': uploadedImageUrls,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  BookEntity toEntity() {
    return BookEntity(
      id: id,
      sellerId: sellerId,
      title: title,
      description: description,
      price: price,
      writer: writer,
      publisher: publisher,
      isbn: isbn,
      category: category,
      condition: condition,
      language: language,
      edition: edition,
      city: city,
      locationText: locationText,
      coverImageUrl: coverImageUrl,
      uploadedImageUrls: uploadedImageUrls,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
