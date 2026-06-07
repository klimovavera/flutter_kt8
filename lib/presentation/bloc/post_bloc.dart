import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/post.dart';
import '../../domain/usecases/get_posts.dart';

// Events
abstract class PostEvent extends Equatable {
  const PostEvent();
  
  @override
  List<Object?> get props => [];
}

class GetPostsEvent extends PostEvent {}

// States
abstract class PostState extends Equatable {
  const PostState();
  
  @override
  List<Object?> get props => [];
}

class PostInitial extends PostState {}

class PostLoading extends PostState {}

class PostLoaded extends PostState {
  final List<Post> posts;
  
  const PostLoaded(this.posts);
  
  @override
  List<Object?> get props => [posts];
}

class PostError extends PostState {
  final String message;
  
  const PostError(this.message);
  
  @override
  List<Object?> get props => [message];
}

// Bloc
class PostBloc extends Bloc<PostEvent, PostState> {
  final GetPosts getPosts;
  
  PostBloc({required this.getPosts}) : super(PostInitial()) {
    on<GetPostsEvent>((event, emit) async {
      emit(PostLoading());
      
      try {
        final posts = await getPosts();
        emit(PostLoaded(posts));
      } catch (e) {
        emit(PostError(e.toString()));
      }
    });
  }
}