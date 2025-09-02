import 'package:dio/dio.dart';
import 'package:oneklik/constants/api_endpoints.dart';
import 'package:oneklik/core/services/http.service.dart';

class AuthDatasource {
  final HttpService httpService;

  AuthDatasource(this.httpService);

  Future<Map<String, dynamic>> onLogin(String nip, String password) async {

    try {
      Map<String, dynamic> body = {
        "nip": "12345678",
        "password": "123456"
      };

      //make http call
      final response = await httpService.dio.post(ApiEndpoints.login, data: body, options: Options(
        headers: {
          'x-mock-response-code': 200
        },
      ));

      return response.data;

    } on DioException catch (e) {
      throw Exception("Server Exception: ${e.message}");
    } on Exception catch (e) {
      throw Exception(e.toString());
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
