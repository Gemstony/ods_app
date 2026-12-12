import 'package:dio/dio.dart';

import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_result.dart';
import '../models/payment_method.dart';

/// Payment-method management for owner and manager.
///
/// Methods (against [basePath], `/owner/payment-methods` by default or
/// `/manager/payment-methods` for the manager variant):
///   list()                    → GET {basePath}
///   create(...)               → POST {basePath}
///   update(id, ...)           → PUT {basePath}/{id}
///   delete(id)                → DELETE {basePath}/{id}
///
/// System methods (ClickPesa) can only have `isActive` changed — the API
/// rejects renames and deletes with a 422.
class PaymentMethodRepository {
  final Dio _dio;
  final String _basePath;

  PaymentMethodRepository({
    Dio? dio,
    String basePath = ApiEndpoints.ownerPaymentMethods,
  })  : _dio = dio ?? ApiClient.instance.dio,
        _basePath = basePath;

  Future<ApiResult<List<PaymentMethod>>> list() {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        _basePath,
      );

      final body = response.data;
      if (body == null) throw StateError('Empty response body');
      final data = body['data'];
      if (data is! List) {
        throw StateError('Unexpected envelope shape: $body');
      }
      return data
          .whereType<Map>()
          .map((j) => PaymentMethod.fromJson(Map<String, dynamic>.from(j)))
          .toList(growable: false);
    });
  }

  Future<ApiResult<PaymentMethod>> create({
    required String name,
    String? description,
    String? paymentNumber,
    String? paymentName,
    bool isActive = true,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        _basePath,
        data: {
          'name': name,
          if (description != null) 'description': description,
          if (paymentNumber != null) 'payment_number': paymentNumber,
          if (paymentName != null) 'payment_name': paymentName,
          'is_active': isActive,
        },
      );
      return PaymentMethod.fromJson(_extractData(response));
    });
  }

  /// Partial update — only the fields passed are sent. The nullable
  /// fields use a sentinel so callers can distinguish "leave unchanged"
  /// (omit) from "clear it" (pass `null`).
  Future<ApiResult<PaymentMethod>> update(
    int id, {
    String? name,
    Object? description = _unset,
    Object? paymentNumber = _unset,
    Object? paymentName = _unset,
    bool? isActive,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.put<Map<String, dynamic>>(
        '$_basePath/$id',
        data: {
          if (name != null) 'name': name,
          if (!identical(description, _unset)) 'description': description,
          if (!identical(paymentNumber, _unset))
            'payment_number': paymentNumber,
          if (!identical(paymentName, _unset)) 'payment_name': paymentName,
          if (isActive != null) 'is_active': isActive,
        },
      );
      return PaymentMethod.fromJson(_extractData(response));
    });
  }

  static const Object _unset = Object();

  Future<ApiResult<void>> delete(int id) {
    return ApiResult.guard(() async {
      await _dio.delete<Map<String, dynamic>>(
        '$_basePath/$id',
      );
    });
  }

  Map<String, dynamic> _extractData(Response<Map<String, dynamic>> response) {
    final body = response.data;
    if (body == null) throw StateError('Empty response body');
    final data = body['data'];
    if (data is! Map<String, dynamic>) {
      throw StateError('Unexpected envelope shape: $body');
    }
    return data;
  }
}
