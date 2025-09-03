import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:oneklik/remote/datasources/auth_datasource.dart';

class AuthRepository {
  final AuthDatasource authDatasource;

  AuthRepository(this.authDatasource);

  Future<Either<String, Map<String, dynamic>>> onLogin(Map<String, dynamic> body) async {
    try {
      final response = await authDatasource.onLogin(body);

      return right(response['data']);
    } on DioException catch (e) {
      print(e);
      return left(e.message!);
    } catch (e) {
      print(e);
      return left(e.toString());
    }
  }
}
