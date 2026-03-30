import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/nearby_books/data/datasources/book_remote_datasource.dart';
import '../../features/nearby_books/data/repositories/book_repository_impl.dart';
import '../../features/nearby_books/domain/repositories/book_repository.dart';
import '../../features/nearby_books/domain/usecases/get_nearby_books_usecase.dart';
import '../../features/nearby_books/domain/usecases/get_book_detail_usecase.dart';
import '../../features/nearby_books/domain/usecases/add_book_usecase.dart';
import '../../features/nearby_books/presentation/bloc/book_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl.registerLazySingleton(() => Supabase.instance.client);

  // ==================== Auth Feature ====================
  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));

  // Blocs
  sl.registerFactory(
    () => AuthBloc(
      registerUseCase: sl(),
      logoutUseCase: sl(),
    ),
  );

  // ==================== Book Feature ====================
  // Data Sources
  sl.registerLazySingleton<BookRemoteDataSource>(
    () => BookRemoteDataSourceImpl(sl()),
  );

  // Repositories
  sl.registerLazySingleton<BookRepository>(
    () => BookRepositoryImpl(sl()),
  );

  // Use Cases
  sl.registerLazySingleton(() => GetNearbyBooksUseCase(sl()));
  sl.registerLazySingleton(() => GetBookDetailUseCase(sl()));
  sl.registerLazySingleton(() => AddBookUseCase(sl()));

  // Blocs
  sl.registerFactory(
    () => BookBloc(
      getNearbyBooksUseCase: sl(),
      getBookDetailUseCase: sl(),
      addBookUseCase: sl(),
    ),
  );
}
