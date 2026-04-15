import 'package:chat_solo/data/repositories/chat_repository_impl.dart';
import 'package:chat_solo/data/sources/chat_remote_data_source.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/chat_repository.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(ChatRemoteDataSource());
});