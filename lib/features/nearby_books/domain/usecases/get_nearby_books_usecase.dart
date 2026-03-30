import '../entities/book_entity.dart';
import '../repositories/book_repository.dart';

class GetNearbyBooksUseCase {
  final BookRepository repository;

  GetNearbyBooksUseCase(this.repository);

  Future<List<BookEntity>> call() async {
    return await repository.getNearbyBooks();
  }
}
