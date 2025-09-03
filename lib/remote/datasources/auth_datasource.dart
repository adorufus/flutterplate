import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:oneklik/constants/api_endpoints.dart';
import 'package:oneklik/core/services/hive_storage_service.dart';
import 'package:oneklik/core/services/http.service.dart';
import 'package:uuid/uuid.dart';

class AuthDatasource {
  final HttpService httpService;
  final HiveStorageService hiveStorageService;

  AuthDatasource(this.httpService, this.hiveStorageService);

  Future<Map<String, dynamic>> onLogin(Map<String, dynamic> body) async {

    try {

      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

      String fcmToken = await hiveStorageService.getAny("fcm_token");
      String deviceModel = Platform.isAndroid ? (await deviceInfo.androidInfo).model : (await deviceInfo.iosInfo).model;
      String deviceId = "$deviceModel/${Uuid().v4()}";


      body["fcm_token"] = fcmToken;
      body["device_id"] = deviceId;
      body["device_model"] = deviceModel;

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
  
  Future<Map<String, dynamic>> onRegister(Map<String, dynamic> body) async {
    try {

      
      final response = await httpService.dio.post(ApiEndpoints.register, data: body);

      return response.data;
    } on DioException catch (e) {
      throw Exception("Server Exception: ${e.message}");
    } on Exception catch (e) {
      throw Exception(e.toString());
    }
  }
}
