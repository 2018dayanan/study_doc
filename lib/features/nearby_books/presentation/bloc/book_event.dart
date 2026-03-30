import 'package:equatable/equatable.dart';
import '../../domain/usecases/add_book_usecase.dart';

abstract class BookEvent extends Equatable {
  const BookEvent();

  @override
  List<Object?> get props => [];
}

class FetchNearbyBooks extends BookEvent {}

class FetchBookDetail extends BookEvent {
  final String bookId;

  const FetchBookDetail(this.bookId);

  @override
  List<Object?> get props => [bookId];
}

class SearchBooks extends BookEvent {
  final String query;

  const SearchBooks(this.query);

  @override
  List<Object?> get props => [query];
}

class FetchBooksByCategory extends BookEvent {
  final String category;

  const FetchBooksByCategory(this.category);

  @override
  List<Object?> get props => [category];
}

class AddBook extends BookEvent {
  final CreateBookParams params;

  const AddBook(this.params);

  @override
  List<Object?> get props => [params];
}
