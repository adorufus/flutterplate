import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:oneklik/remote/datasources/auth_datasource.dart';

class AuthRepository {
  final AuthDatasource authDatasource;

  AuthRepository(this.authDatasource);

  Future<Either<String, Map<String, dynamic>>> onLogin(String nip, String password) async {
    try {
      final response = await authDatasource.onLogin(nip, password);

      return right(response['data']);
    } on DioException catch (e) {
      return left(e.message!);
    } catch (e) {
      return left(e.toString());
    }
  }
}
