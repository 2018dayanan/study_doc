import '../entities/book_entity.dart';
import '../usecases/add_book_usecase.dart';

abstract class BookRepository {
  /// Fetch all active book listings
  Future<List<BookEntity>> getNearbyBooks();

  /// Fetch a single book by ID
  Future<BookEntity> getBookById(String id);

  /// Fetch books by category
  Future<List<BookEntity>> getBooksByCategory(String category);

  /// Search books by title or description
  Future<List<BookEntity>> searchBooks(String query);

  /// Create a new book listing
  Future<BookEntity> createBook(CreateBookParams params);
}
