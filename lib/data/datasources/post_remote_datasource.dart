import '../models/post_model.dart';
import '../../core/network/dio_client.dart';

class PostRemoteDataSource {
  final DioClient dioClient;
  
  PostRemoteDataSource({required this.dioClient});
  
  Future<List<PostModel>> getPosts() async {
    final response = await dioClient.get('/posts');
    
    if (response.statusCode == 200) {
      final List<dynamic> data = response.data;
      return data.map((json) => PostModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }
}