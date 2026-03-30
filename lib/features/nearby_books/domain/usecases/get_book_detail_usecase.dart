import '../entities/book_entity.dart';
import '../repositories/book_repository.dart';

class GetBookDetailUseCase {
  final BookRepository repository;

  GetBookDetailUseCase(this.repository);

  Future<BookEntity> call(String id) async {
    return await repository.getBookById(id);
  }
}
