import 'package:dio/dio.dart';
import 'package:lost_and_found_starter/core/api/api_endpoints.dart';
import 'package:lost_and_found_starter/core/api/api_service.dart';
import 'package:lost_and_found_starter/core/error/failure.dart';
import 'package:lost_and_found_starter/core/storage/token_service.dart';
import 'package:lost_and_found_starter/features/auth/data/datasources/auth_datasource.dart';
import 'package:lost_and_found_starter/features/auth/data/models/auth_api_model.dart';
import 'package:lost_and_found_starter/features/auth/domain/entities/auth_entity.dart';

class AuthRemoteDataSource implements IAuthRemoteDataSource {
  final Dio _dio;
  final TokenStorage _tokenStorage;

  AuthRemoteDataSource({
    required ApiService api,
    required this._tokenStorage,
  }) : _dio = api.dio;

  @override
  Future<AuthEntity> register(AuthEntity user) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.register,
        data: AuthApiModel.toJson(user),
      );

      // The server sends { success: true, data: { user: {...}, tokens: {...} } }
      final data = response.data['data'];

      return AuthApiModel.fromJson(data['user']).toEntity();
    } on DioException catch (e) {
      // No response: no internet, timeout, or the server is off
      if (e.response == null) throw const NetworkFailure();

      // The server answered with an error message
      throw ApiFailure(
        e.response!.data['error']['message'],
        statusCode: e.response!.statusCode,
      );
    }
  }

  @override
  Future<AuthEntity> login(String email, String password) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.login,
        data: {'email': email, 'password': password},
      );

      // The server sends { success: true, data: { user: {...}, tokens: {...} } }
      final data = response.data['data'];

      await _tokenStorage.saveToken(data['tokens']['accessToken']);
      return AuthApiModel.fromJson(data['user']).toEntity();
    } on DioException catch (e) {
      if (e.response == null) throw const NetworkFailure();

      throw ApiFailure(
        e.response!.data['error']['message'],
        statusCode: e.response!.statusCode,
      );
    }
  }
}
