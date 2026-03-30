import '../../domain/entities/book_entity.dart';
import '../../domain/repositories/book_repository.dart';
import '../../domain/usecases/add_book_usecase.dart';
import '../datasources/book_remote_datasource.dart';

class BookRepositoryImpl implements BookRepository {
  final BookRemoteDataSource remoteDataSource;

  BookRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<BookEntity>> getNearbyBooks() async {
    final books = await remoteDataSource.getNearbyBooks();
    return books.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<BookEntity> getBookById(String id) async {
    final book = await remoteDataSource.getBookById(id);
    return book.toEntity();
  }

  @override
  Future<List<BookEntity>> getBooksByCategory(String category) async {
    final books = await remoteDataSource.getBooksByCategory(category);
    return books.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<List<BookEntity>> searchBooks(String query) async {
    final books = await remoteDataSource.searchBooks(query);
    return books.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<BookEntity> createBook(CreateBookParams params) async {
    final book = await remoteDataSource.createBook(params);
    return book.toEntity();
  }
}
