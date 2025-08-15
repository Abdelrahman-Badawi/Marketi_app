import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  Dio? dio;
  DioHelper() {
    dio ??= Dio(
      BaseOptions(
        baseUrl: ApiEndpoint.baseUrl,
        receiveDataWhenStatusError: true,
      ),
    );
    dio!.interceptors.add(PrettyDioLogger());
  }
  getRequest({required String endpoint, Map<String, dynamic>? query}) async {
    try {
      Response response = await dio!.get(endpoint, queryParameters: query);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  postRequest({
    required String endpoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      final Response response = await dio!.post(endpoint, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  putRequest({
    required String endpoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      final Response response = await dio!.put(endpoint, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  patchRequest({
    required String endpoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      final Response response = await dio!.patch(endpoint, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
