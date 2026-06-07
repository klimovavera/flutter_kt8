import '../entities/post.dart';
import '../../data/repositories/post_repository_impl.dart';

class GetPosts {
  final PostRepositoryImpl repository;
  
  GetPosts(this.repository);
  
  Future<List<Post>> call() async {
    return await repository.getPosts();
  }
}