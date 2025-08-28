import 'package:dio/dio.dart';
import 'package:marketi_app/core/networking/api_endpoint.dart';
import 'package:marketi_app/core/utils/storage_helper.dart';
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
    dio!.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await StorageHelper().getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
      ),
    );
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

  deleteRequest({
    required String endpoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      final Response response = await dio!.delete(endpoint, data: data);
    } catch (e) {
      rethrow;
    }
  }
}


// postRequest({
//     required String endpoint,
//     required Map<String, dynamic> data,
//   }) async {
//     try {
//       final Response response = await dio!.post(endpoint, data: data);
//       return response;
//     } catch (e) {
//       rethrow;
//     }
//   }

