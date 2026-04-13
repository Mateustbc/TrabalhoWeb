import 'package:dio/dio.dart';
import '../models/user.dart';

class UserService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://69dbf987560857310a082cea.mockapi.io/api/v1',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<List<User>> getAll() async {
    final response = await _dio.get('/users');
    final List data = response.data;
    return data.map((e) => User.fromJson(e)).toList();
  }

  Future<User> getById(String id) async {
    final response = await _dio.get('/users/$id');
    return User.fromJson(response.data);
  }

  Future<User> create(User user) async {
    final response = await _dio.post('/users', data: user.toJson());
    return User.fromJson(response.data);
  }

  Future<User> update(String id, User user) async {
    final response = await _dio.put('/users/$id', data: user.toJson());
    return User.fromJson(response.data);
  }

  Future<void> delete(String id) async {
    await _dio.delete('/users/$id');
  }
}
