import 'package:get_it/get_it.dart';
import '../../data/datasources/post_remote_datasource.dart';
import '../../data/repositories/post_repository_impl.dart';
import '../../domain/usecases/get_posts.dart';
import '../../presentation/bloc/post_bloc.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

class ServiceLocator {
  static void init() {
    // Bloc
    sl.registerFactory(() => PostBloc(getPosts: sl()));
    
    // Use cases
    sl.registerLazySingleton(() => GetPosts(sl()));
    
    // Repositories
    sl.registerLazySingleton(() => PostRepositoryImpl(remoteDataSource: sl()));
    
    // Data sources
    sl.registerLazySingleton(() => PostRemoteDataSource(dioClient: sl()));
    
    // Core
    sl.registerLazySingleton(() => DioClient());
  }
}