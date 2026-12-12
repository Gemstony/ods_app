import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/network/api_interceptors.dart';
import 'package:ods_app/core/network/api_result.dart';
import 'package:ods_app/data/models/payment_method.dart';
import 'package:ods_app/data/repositories/payment_method_repository.dart';

class _CapturingAdapter implements HttpClientAdapter {
  _CapturingAdapter({required this.statusCode, required this.body});
  final int statusCode;
  final Map<String, dynamic>? body;

  RequestOptions? lastRequest;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    lastRequest = options;
    return ResponseBody.fromString(
      body == null ? '' : jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

Dio _dioWith(_CapturingAdapter adapter) {
  final dio = Dio(BaseOptions(
    baseUrl: 'http://localhost:8000/api/v1',
    validateStatus: (s) => s != null && s < 400,
  ));
  dio.httpClientAdapter = adapter;
  dio.interceptors.add(ErrorMappingInterceptor());
  return dio;
}

Map<String, dynamic> _methodJson({
  int id = 1,
  String name = 'ClickPesa',
  String slug = 'clickpesa',
  bool isSystem = true,
  bool isActive = true,
  String? description = 'Online USSD push payment.',
  String? paymentNumber,
  String? paymentName,
}) =>
    {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'payment_number': paymentNumber,
      'payment_name': paymentName,
      'is_system': isSystem,
      'is_active': isActive,
      'sort_order': 0,
      'updated_at': '2026-12-12T07:00:00+00:00',
    };

Map<String, dynamic> _successEnvelope(dynamic data) => {
      'success': true,
      'message': 'OK',
      'data': data,
    };

void main() {
  group('PaymentMethodRepository.list', () {
    test('GETs the collection and parses each method', () async {
      final adapter = _CapturingAdapter(
        statusCode: 200,
        body: _successEnvelope([
          _methodJson(),
          _methodJson(
            id: 2,
            name: 'Cash',
            slug: 'cash',
            isSystem: false,
            description: null,
          ),
        ]),
      );
      final repo = PaymentMethodRepository(dio: _dioWith(adapter));

      final result = await repo.list();

      expect(result, isA<ApiSuccess<List<PaymentMethod>>>());
      final methods = result.dataOrNull!;
      expect(methods, hasLength(2));
      expect(methods.first.slug, 'clickpesa');
      expect(methods.first.isSystem, isTrue);
      expect(methods.last.isSystem, isFalse);
      expect(methods.last.description, isNull);
      expect(adapter.lastRequest!.path, '/owner/payment-methods');
      expect(adapter.lastRequest!.method, 'GET');
    });
  });

  group('PaymentMethodRepository.create', () {
    test('POSTs name/description and returns the created method', () async {
      final adapter = _CapturingAdapter(
        statusCode: 201,
        body: _successEnvelope(_methodJson(
          id: 9,
          name: 'Direct Lipa Namba',
          slug: 'direct_lipa_namba',
          isSystem: false,
          paymentNumber: '0754123456',
          paymentName: 'ODS Logistics Ltd',
        )),
      );
      final repo = PaymentMethodRepository(dio: _dioWith(adapter));

      final result = await repo.create(
        name: 'Direct Lipa Namba',
        description: 'Pay directly.',
        paymentNumber: '0754123456',
        paymentName: 'ODS Logistics Ltd',
      );

      expect(result, isA<ApiSuccess<PaymentMethod>>());
      expect(result.dataOrNull!.slug, 'direct_lipa_namba');
      expect(result.dataOrNull!.paymentNumber, '0754123456');
      expect(result.dataOrNull!.paymentName, 'ODS Logistics Ltd');
      expect(adapter.lastRequest!.method, 'POST');

      final sent = adapter.lastRequest!.data as Map<String, dynamic>;
      expect(sent['name'], 'Direct Lipa Namba');
      expect(sent['description'], 'Pay directly.');
      expect(sent['payment_number'], '0754123456');
      expect(sent['payment_name'], 'ODS Logistics Ltd');
      expect(sent['is_active'], true);
      // Server-owned fields must not be sent.
      expect(sent.containsKey('slug'), isFalse);
      expect(sent.containsKey('is_system'), isFalse);
    });

    test('maps 422 to validation failure', () async {
      final adapter = _CapturingAdapter(
        statusCode: 422,
        body: {
          'success': false,
          'message': 'Validation failed.',
          'errors': {
            'name': ['The name has already been taken.'],
          },
        },
      );
      final repo = PaymentMethodRepository(dio: _dioWith(adapter));

      final result = await repo.create(name: 'Cash');

      expect(result, isA<ApiFailure>());
      expect(
        result.failureOrNull!.fieldErrors['name'],
        contains('The name has already been taken.'),
      );
    });
  });

  group('PaymentMethodRepository.update', () {
    test('PUTs only provided fields', () async {
      final adapter = _CapturingAdapter(
        statusCode: 200,
        body: _successEnvelope(_methodJson(isActive: false)),
      );
      final repo = PaymentMethodRepository(dio: _dioWith(adapter));

      final result = await repo.update(1, isActive: false);

      expect(result, isA<ApiSuccess<PaymentMethod>>());
      expect(result.dataOrNull!.isActive, isFalse);
      expect(adapter.lastRequest!.path, '/owner/payment-methods/1');
      expect(adapter.lastRequest!.method, 'PUT');

      final sent = adapter.lastRequest!.data as Map<String, dynamic>;
      expect(sent, {'is_active': false});
    });
  });

  group('PaymentMethodRepository.delete', () {
    test('DELETEs the method', () async {
      final adapter = _CapturingAdapter(
        statusCode: 200,
        body: {
          'success': true,
          'message': 'Payment method deleted.',
          'data': null
        },
      );
      final repo = PaymentMethodRepository(dio: _dioWith(adapter));

      final result = await repo.delete(2);

      expect(result, isA<ApiSuccess<void>>());
      expect(adapter.lastRequest!.path, '/owner/payment-methods/2');
      expect(adapter.lastRequest!.method, 'DELETE');
    });

    test('surfaces the 422 system-method guard', () async {
      final adapter = _CapturingAdapter(
        statusCode: 422,
        body: {
          'success': false,
          'message': 'System payment methods cannot be deleted.',
          'errors': null,
        },
      );
      final repo = PaymentMethodRepository(dio: _dioWith(adapter));

      final result = await repo.delete(1);

      expect(result, isA<ApiFailure>());
      expect(
        result.failureOrNull!.message,
        'System payment methods cannot be deleted.',
      );
    });
  });
}
