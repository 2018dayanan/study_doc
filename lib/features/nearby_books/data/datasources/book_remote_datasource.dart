import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/book_dto.dart';
import '../../domain/usecases/add_book_usecase.dart';

abstract class BookRemoteDataSource {
  Future<List<BookDto>> getNearbyBooks();
  Future<BookDto> getBookById(String id);
  Future<List<BookDto>> getBooksByCategory(String category);
  Future<List<BookDto>> searchBooks(String query);
  Future<BookDto> createBook(CreateBookParams params);
}

class BookRemoteDataSourceImpl implements BookRemoteDataSource {
  final SupabaseClient supabaseClient;

  BookRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<List<BookDto>> getNearbyBooks() async {
    try {
      debugPrint('Fetching nearby books from Supabase...');
      
      final response = await supabaseClient
          .from('book_listings')
          .select()
          .eq('is_active', true)
          .order('created_at', ascending: false);

      debugPrint('Raw response type: ${response.runtimeType}');
      debugPrint('Raw response: $response');
      debugPrint('Response length: ${(response as List).length}');

      final books = response.map((json) {
        debugPrint('Parsing book: $json');
        return BookDto.fromJson(json);
      }).toList();

      debugPrint('Successfully parsed ${books.length} books');
      return books;
    } catch (e, stackTrace) {
      debugPrint('Error fetching books: $e');
      debugPrint('StackTrace: $stackTrace');
      rethrow;
    }
  }

  @override
  Future<BookDto> getBookById(String id) async {
    final response = await supabaseClient
        .from('book_listings')
        .select()
        .eq('id', id)
        .single();

    return BookDto.fromJson(response);
  }

  @override
  Future<List<BookDto>> getBooksByCategory(String category) async {
    final response = await supabaseClient
        .from('book_listings')
        .select()
        .eq('is_active', true)
        .eq('category', category)
        .order('created_at', ascending: false);

    return (response as List).map((json) => BookDto.fromJson(json)).toList();
  }

  @override
  Future<List<BookDto>> searchBooks(String query) async {
    final response = await supabaseClient
        .from('book_listings')
        .select()
        .eq('is_active', true)
        .or('title.ilike.%$query%,description.ilike.%$query%')
        .order('created_at', ascending: false);

    return (response as List).map((json) => BookDto.fromJson(json)).toList();
  }

  @override
  Future<BookDto> createBook(CreateBookParams params) async {
    final userId = supabaseClient.auth.currentUser?.id;
    if (userId == null) {
      throw Exception('User not authenticated');
    }

    final response = await supabaseClient
        .from('book_listings')
        .insert({
          'seller_id': userId,
          'title': params.title,
          'description': params.description,
          'price': params.price,
          'writer': params.writer,
          'publisher': params.publisher,
          'isbn': params.isbn,
          'category': params.category,
          'condition': params.condition,
          'language': params.language,
          'edition': params.edition,
          'city': params.city,
          'location_text': params.locationText,
          'cover_image_url': params.coverImageUrl,
          'uploaded_image_urls': params.uploadedImageUrls,
        })
        .select()
        .single();

    return BookDto.fromJson(response);
  }
}
