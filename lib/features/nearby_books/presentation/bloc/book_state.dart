import 'package:equatable/equatable.dart';
import '../../domain/entities/book_entity.dart';

abstract class BookState extends Equatable {
  const BookState();

  @override
  List<Object?> get props => [];
}

class BookInitial extends BookState {}

class BookLoading extends BookState {}

class BooksLoaded extends BookState {
  final List<BookEntity> books;

  const BooksLoaded(this.books);

  @override
  List<Object?> get props => [books];
}

class BookDetailLoaded extends BookState {
  final BookEntity book;

  const BookDetailLoaded(this.book);

  @override
  List<Object?> get props => [book];
}

class BookAdded extends BookState {
  final BookEntity book;

  const BookAdded(this.book);

  @override
  List<Object?> get props => [book];
}

class BookError extends BookState {
  final String message;

  const BookError(this.message);

  @override
  List<Object?> get props => [message];
}
