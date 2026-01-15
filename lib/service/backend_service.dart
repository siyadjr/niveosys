import 'dart:developer';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:machine_task_new/model/items_model.dart';
import 'package:machine_task_new/service/local_storage_service.dart';

class BackendService {
  static const String baseUrl = 'https://erpapi.niveosys.org';
  final LocalStorageService _localStorageService = LocalStorageService();

  //Cant recieve Token from api eventhough status code is "200(success)"
  //Since no token recived im unable to test other apis like login, fetch items , delete item etc
  //Tried to create app with static data without api integration but the task requirement is to integrate api

  // =======================================Auth======================================
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      connectTimeout: const Duration(seconds: 15),
    ),
  );
  Future<String?> generateToken(Map<String, dynamic> data) async {
    try {
      log('generateToken - sending payload: ${jsonEncode(data)}');
      final response = await _dio.post('/API/Auth/TokenGeneration', data: data);

      if (response.statusCode == 200 || response.statusCode == 201) {
        log('Token generated successfully: ${response.data}');
        //{success: false, message: An error occurred while generating the token, data: null, errors: [Arithmetic operation resulted in an overflow.]}
        if (response.data['success'] == true) {
          final d = response.data as Map;
          if (d.containsKey('token')) return d['token']?.toString();
          if (d.containsKey('Token')) return d['Token']?.toString();
          if (d.containsKey('data')) return d['data']?.toString();
          return response.data.toString();
        }
      } else {
        log('Failed to generate token: ${response.statusCode}');
      }
    } catch (e) {
      if (e is DioException) {
        log(
          'DioException in generateToken: ${e.response?.statusCode} ${e.response?.data}',
        );
        // If server complains about missing fields inside 'request', retry once
        try {
          final status = e.response?.statusCode;
          final respData = e.response?.data;
          if (status == 400 &&
              data.containsKey('request') &&
              data['request'] is Map) {
            final fallback = data['request'] as Map<String, dynamic>;
            log(
              'generateToken - retrying with flattened payload: ${jsonEncode(fallback)}',
            );
            final retryResp = await _dio.post(
              '/API/Auth/TokenGeneration',
              data: fallback,
            );
            if (retryResp.statusCode == 200) {
              log('Token generated successfully on retry: ${retryResp.data}');
              if (retryResp.data is Map) {
                final d = retryResp.data as Map;
                if (d.containsKey('token')) return d['token']?.toString();
                if (d.containsKey('Token')) return d['Token']?.toString();
                if (d.containsKey('data')) return d['data']?.toString();
              }
              return retryResp.data.toString();
            } else {
              log('Retry failed: ${retryResp.statusCode}');
            }
          }
        } catch (retryError) {
          log('Retry error in generateToken: $retryError');
        }
      } else {
        log('Exception in generateToken: $e');
      }
      rethrow;
    }
  }

  Future<void> refreshToken() async {
    try {
      final response = await _dio.post('/API/Auth/RefreshToken');

      if (response.statusCode == 200) {
        log('Token refreshed successfully: ${response.data}');
      } else {
        log('Failed to refresh token: ${response.statusCode}');
      }
    } catch (e) {
      if (e is DioException) {
        log(
          'DioException in refreshToken: ${e.response?.statusCode} ${e.response?.data}',
        );
      } else {
        log('Exception in refreshToken: $e');
      }
      rethrow;
    }
  }

  Future<void> login(String token) async {
    try {
      final response = await _dio.post(
        '/API/Auth/Login',
        data: {
          'request': {'Token': token},
        },
      );

      if (response.statusCode == 200) {
        log('Login successful: ${response.data}');
      } else {
        log('Failed to login: ${response.statusCode}');
      }
    } catch (e) {
      if (e is DioException) {
        log(
          'DioException in login: ${e.response?.statusCode} ${e.response?.data}',
        );
      } else {
        log('Exception in login: $e');
      }
      rethrow;
    }
  }

  // ======================================Items==================================

  Future<void> fetchAllItems() async {
    try {
      final token = await _localStorageService.getToken();
      log(' fetchAllItems - using token: $token');
      final response = await _dio.get(
        '/Item/GetAllItems',

        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        log('Fetched all items successfully: ${response.data}');
      } else {
        log('Failed to fetch items: ${response.statusCode}');
      }
    } catch (e) {
      if (e is DioException) {
        log(
          'DioException in fetchAllItems: ${e.response?.statusCode} ${e.response?.data}',
        );
      } else {
        log('Exception in fetchAllItems: $e');
      }
      rethrow;
    }
  }

  Future<void> deleteItem() async {
    try {
      final token = await _localStorageService.getToken();
      log(' deleteItem - using token: $token');
      final response = await _dio.post(
        '/Item/DeleteItem',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        log('Item deleted successfully: ${response.data}');
        final items = ItemsModel.fromJson(response.data);
      } else {
        log('Failed to delete item: ${response.statusCode}');
      }
    } catch (e) {
      if (e is DioException) {
        log(
          'DioException in deleteItem: ${e.response?.statusCode} ${e.response?.data}',
        );
      } else {
        log('Exception in deleteItem: $e');
      }
      rethrow;
    }
  }
}
