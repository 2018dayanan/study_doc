import 'package:equatable/equatable.dart';

class BookEntity extends Equatable {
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

  const BookEntity({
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

  @override
  List<Object?> get props => [
        id,
        sellerId,
        title,
        description,
        price,
        writer,
        publisher,
        isbn,
        category,
        condition,
        language,
        edition,
        city,
        locationText,
        coverImageUrl,
        uploadedImageUrls,
        isActive,
        createdAt,
        updatedAt,
      ];
}
