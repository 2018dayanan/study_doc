import '../entities/book_entity.dart';
import '../repositories/book_repository.dart';

class AddBookUseCase {
  final BookRepository repository;

  AddBookUseCase(this.repository);

  Future<BookEntity> call(CreateBookParams params) async {
    return await repository.createBook(params);
  }
}

class CreateBookParams {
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

  const CreateBookParams({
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
  });

  Map<String, dynamic> toJson() {
    return {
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
    };
  }
}
