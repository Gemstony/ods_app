import 'package:dio/dio.dart';

import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_result.dart';
import '../models/manager_delivery_pricing.dart';
import '../models/setting.dart';

class ManagerSettingsRepository {
  final Dio _dio;

  ManagerSettingsRepository({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  Future<ApiResult<Map<String, List<Setting>>>> listOperationalSettings() {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.managerSettings,
      );
      final data = _extractData(response);
      if (data is! Map<String, dynamic>) {
        throw StateError('Unexpected manager settings response: $data');
      }
      final grouped = <String, List<Setting>>{};

      data.forEach((category, items) {
        if (items is List) {
          grouped[category] = items
              .whereType<Map>()
              .map((json) => Setting.fromJson(Map<String, dynamic>.from(json)))
              .toList(growable: false);
        }
      });

      return grouped;
    });
  }

  Future<ApiResult<List<Setting>>> updateOperationalSettings(
    List<MapEntry<String, dynamic>> updates,
  ) {
    return ApiResult.guard(() async {
      final response = await _dio.put<Map<String, dynamic>>(
        ApiEndpoints.managerSettings,
        data: {
          'settings': updates
              .map((entry) => {'key': entry.key, 'value': entry.value})
              .toList(growable: false),
        },
      );
      final data = _extractData(response);
      if (data is! List) {
        throw StateError('Unexpected manager settings response: $data');
      }

      return data
          .whereType<Map>()
          .map((json) => Setting.fromJson(Map<String, dynamic>.from(json)))
          .toList(growable: false);
    });
  }

  Future<ApiResult<ManagerDeliveryPricing>> getDeliveryPricing() {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.managerPricingConfig,
      );
      final data = _extractData(response);
      if (data is! Map<String, dynamic>) {
        throw StateError('Unexpected manager pricing response: $data');
      }
      return ManagerDeliveryPricing.fromJson(data);
    });
  }

  Future<ApiResult<ManagerDeliveryPricing>> updateDeliveryPricing(
    ManagerDeliveryPricing pricing,
  ) {
    return ApiResult.guard(() async {
      final response = await _dio.put<Map<String, dynamic>>(
        ApiEndpoints.managerPricingConfig,
        data: pricing.toUpdatePayload(),
      );
      final data = _extractData(response);
      if (data is! Map<String, dynamic>) {
        throw StateError('Unexpected manager pricing response: $data');
      }
      return ManagerDeliveryPricing.fromJson(data);
    });
  }

  Object? _extractData(Response<Map<String, dynamic>> response) {
    final body = response.data;
    if (body == null) {
      throw StateError('Empty response body');
    }
    final data = body['data'];
    if (data is! Map<String, dynamic> && data is! List) {
      throw StateError('Unexpected response envelope: $body');
    }
    return data;
  }
}
