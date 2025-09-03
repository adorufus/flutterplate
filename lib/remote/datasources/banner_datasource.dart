import 'package:dio/dio.dart';
import 'package:oneklik/core/services/http.service.dart';
import 'package:oneklik/remote/models/banner_response.dart';

class BannerDatasource {
  final HttpService httpService;

  BannerDatasource(this.httpService);

  Future<BannerResponse> getBanners() async {
    try {
      final response = await httpService.dio.get('banner');
      return BannerResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.message);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
