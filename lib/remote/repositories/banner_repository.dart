import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:oneklik/remote/datasources/banner_datasource.dart';
import 'package:oneklik/remote/models/banner_response.dart';

class BannerRepository {
  final BannerDatasource bannerDatasource;

  BannerRepository(this.bannerDatasource);

  Future<Either<String, BannerResponse>> getBanners() async {
    try {
      final response = await bannerDatasource.getBanners();
      return right(response);
    } on DioException catch (e) {
      return left(e.message ?? "Unknown error");
    } catch (e) {
      return left(e.toString());
    }
  }
}
