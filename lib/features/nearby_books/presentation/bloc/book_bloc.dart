import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_nearby_books_usecase.dart';
import '../../domain/usecases/get_book_detail_usecase.dart';
import '../../domain/usecases/add_book_usecase.dart';
import 'book_event.dart';
import 'book_state.dart';

class BookBloc extends Bloc<BookEvent, BookState> {
  final GetNearbyBooksUseCase getNearbyBooksUseCase;
  final GetBookDetailUseCase getBookDetailUseCase;
  final AddBookUseCase addBookUseCase;

  BookBloc({
    required this.getNearbyBooksUseCase,
    required this.getBookDetailUseCase,
    required this.addBookUseCase,
  }) : super(BookInitial()) {
    on<FetchNearbyBooks>(_onFetchNearbyBooks);
    on<FetchBookDetail>(_onFetchBookDetail);
    on<AddBook>(_onAddBook);
  }

  Future<void> _onFetchNearbyBooks(
    FetchNearbyBooks event,
    Emitter<BookState> emit,
  ) async {
    debugPrint('BookBloc: FetchNearbyBooks event received');
    emit(BookLoading());
    try {
      debugPrint('BookBloc: Calling getNearbyBooksUseCase...');
      final books = await getNearbyBooksUseCase();
      debugPrint('BookBloc: Received ${books.length} books');
      emit(BooksLoaded(books));
    } catch (e, stackTrace) {
      debugPrint('BookBloc Error: $e');
      debugPrint('BookBloc StackTrace: $stackTrace');
      emit(BookError(e.toString()));
    }
  }

  Future<void> _onFetchBookDetail(
    FetchBookDetail event,
    Emitter<BookState> emit,
  ) async {
    emit(BookLoading());
    try {
      final book = await getBookDetailUseCase(event.bookId);
      emit(BookDetailLoaded(book));
    } catch (e) {
      emit(BookError(e.toString()));
    }
  }

  Future<void> _onAddBook(
    AddBook event,
    Emitter<BookState> emit,
  ) async {
    emit(BookLoading());
    try {
      debugPrint('BookBloc: Adding new book...');
      final book = await addBookUseCase(event.params);
      debugPrint('BookBloc: Book added successfully - ${book.title}');
      emit(BookAdded(book));
      // Refresh the list
      final books = await getNearbyBooksUseCase();
      emit(BooksLoaded(books));
    } catch (e, stackTrace) {
      debugPrint('BookBloc Error adding book: $e');
      debugPrint('BookBloc StackTrace: $stackTrace');
      emit(BookError(e.toString()));
    }
  }
}
