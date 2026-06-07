import '../../domain/entities/post.dart';
import '../datasources/post_remote_datasource.dart';

class PostRepositoryImpl {
  final PostRemoteDataSource remoteDataSource;
  
  PostRepositoryImpl({required this.remoteDataSource});
  
  Future<List<Post>> getPosts() async {
    try {
      final postsModel = await remoteDataSource.getPosts();
      return postsModel.map((model) => Post(
        id: model.id,
        userId: model.userId,
        title: model.title,
        body: model.body,
      )).toList();
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}