import 'package:dio/dio.dart';

import '../../core/network/api_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/network/api_result.dart';
import '../models/delivery.dart';
import '../models/delivery_input.dart';
import '../models/package_verify_result.dart';
import '../models/verification_issue_result.dart';

class DeliveryRepository {
  final Dio _dio;

  DeliveryRepository({Dio? dio}) : _dio = dio ?? ApiClient.instance.dio;

  // ════════════════════════════════════════════════════════════
  // Distributor (Phase 7)
  // ════════════════════════════════════════════════════════════

  Future<ApiResult<List<Delivery>>> listMine({
    DeliveryStatus? status,
    ServiceType? serviceType,
    int? limit,
    int? offset,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.distributorDeliveries,
        queryParameters: {
          if (status != null) 'status': status.name,
          if (serviceType != null) 'service_type': serviceType.name,
          if (limit != null) 'limit': limit,
          if (offset != null) 'offset': offset,
        },
      );

      final data = _extractData(response);
      return _extractList(data, Delivery.fromJson);
    });
  }

  Future<ApiResult<Delivery>> getMine(int id) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiEndpoints.distributorDeliveries}/$id',
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  Future<ApiResult<Delivery>> create(CreateDeliveryInput input) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.distributorDeliveries,
        data: input.toJson(),
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  Future<ApiResult<PricePreviewResult>> pricePreview(
    PricePreviewInput input,
  ) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.distributorPricePreview,
        data: input.toJson(),
      );
      return PricePreviewResult.fromJson(_extractData(response));
    });
  }

  /// POST /distributor/deliveries/{id}/verification/issue
  ///
  /// Generates both verification codes. The server stores them encrypted so
  /// the distributor can retrieve them again through [getVerificationCodes].
  Future<ApiResult<VerificationIssueResult>> issueVerificationCodes(
    int deliveryId,
  ) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiEndpoints.distributorDeliveries}/$deliveryId/verification/issue',
      );
      return VerificationIssueResult.fromJson(_extractData(response));
    });
  }

  /// GET /distributor/deliveries/{id}/verification
  Future<ApiResult<VerificationCodesSnapshot>> getVerificationCodes(
    int deliveryId,
  ) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiEndpoints.distributorDeliveries}/$deliveryId/verification',
      );
      return VerificationCodesSnapshot.fromJson(_extractData(response));
    });
  }

  // ════════════════════════════════════════════════════════════
  // Manager (Phase 6)
  // ════════════════════════════════════════════════════════════

  Future<ApiResult<List<Delivery>>> listForBranch({
    List<DeliveryStatus>? statuses,
    ServiceType? serviceType,
    int? perPage,
    int page = 1,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.managerDeliveries,
        queryParameters: {
          if (statuses != null && statuses.isNotEmpty)
            'status': statuses.map((s) => s.name).join(','),
          if (serviceType != null) 'service_type': serviceType.name,
          if (perPage != null) 'per_page': perPage,
          'page': page,
        },
      );

      final data = _extractData(response);
      return _extractList(data, Delivery.fromJson);
    });
  }

  Future<ApiResult<Delivery>> getForBranch(int id) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiEndpoints.managerDeliveries}/$id',
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  /// GET /manager/deliveries/{id}/verification-code
  ///
  /// Managers can view only the pickup code for deliveries in their branch.
  Future<ApiResult<ManagerVerificationCodeSnapshot>> getManagerVerificationCode(
      int id) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiEndpoints.managerDeliveries}/$id/verification-code',
      );
      return ManagerVerificationCodeSnapshot.fromJson(_extractData(response));
    });
  }

  Future<ApiResult<List<Delivery>>> listAtBranch() {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.managerPackages,
      );
      final data = _extractData(response);
      return _extractList(data, Delivery.fromJson);
    });
  }

  Future<ApiResult<Delivery>> assignManagerPackageToRider(
    int deliveryId,
    int riderId,
  ) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiEndpoints.managerPackages}/$deliveryId/assign',
        data: {'rider_id': riderId},
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  // ════════════════════════════════════════════════════════════
  // Rider (Phase 8, modified Phase 12.3)
  // ════════════════════════════════════════════════════════════

  Future<ApiResult<List<Delivery>>> listForRider({
    List<DeliveryStatus>? statuses,
    ServiceType? serviceType,
    int? perPage,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.riderDeliveries,
        queryParameters: {
          if (statuses != null && statuses.isNotEmpty)
            'status': statuses.map((s) => s.name).join(','),
          if (serviceType != null) 'service_type': serviceType.name,
          if (perPage != null) 'per_page': perPage,
        },
      );

      final data = _extractData(response);
      return _extractList(data, Delivery.fromJson);
    });
  }

  Future<ApiResult<Delivery>> getRiderDelivery(int id) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '${ApiEndpoints.riderDeliveries}/$id',
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  Future<ApiResult<Delivery>> acceptRiderDelivery(int id) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiEndpoints.riderDeliveries}/$id/accept',
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  /// POST /rider/deliveries/{id}/pickup
  ///
  /// Phase 12.3: optional `verificationCode` — when the backend gate is
  /// armed, omitting it returns 422 with a `no_code_provided` message
  /// that triggers the app's code-entry sheet.
  Future<ApiResult<Delivery>> pickupRiderDelivery(
    int id, {
    String? verificationCode,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiEndpoints.riderDeliveries}/$id/pickup',
        data: {
          if (verificationCode != null && verificationCode.isNotEmpty)
            'verification_code': verificationCode,
        },
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  /// POST /rider/deliveries/{id}/deliver
  ///
  /// Phase 12.3: optional `verificationCode` (RECIPIENT_CODE).
  Future<ApiResult<Delivery>> deliverRiderDelivery(
    int id, {
    String? verificationCode,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiEndpoints.riderDeliveries}/$id/deliver',
        data: {
          if (verificationCode != null && verificationCode.isNotEmpty)
            'verification_code': verificationCode,
        },
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  // ════════════════════════════════════════════════════════════
  // Receiver (Phase 9, modified Phase 12.3)
  // ════════════════════════════════════════════════════════════

  Future<ApiResult<List<Delivery>>> listReceiverPackages({
    List<DeliveryStatus>? statuses,
    int? perPage,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiEndpoints.receiverPackages,
        queryParameters: {
          if (statuses != null && statuses.isNotEmpty)
            'status': statuses.map((s) => s.name).join(','),
          if (perPage != null) 'per_page': perPage,
        },
      );

      final data = _extractData(response);
      return _extractList(data, Delivery.fromJson);
    });
  }

  Future<ApiResult<PackageVerifyResult>> verifyReceiverPackage(int id) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiEndpoints.receiverPackages}/$id/verify',
      );
      return PackageVerifyResult.fromJson(_extractData(response));
    });
  }

  /// POST /receiver/packages/{id}/release
  ///
  /// Phase 12.3: optional `verificationCode` (DISTRIBUTOR_CODE).
  Future<ApiResult<Delivery>> releaseReceiverPackage(
    int id, {
    String? verificationCode,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '${ApiEndpoints.receiverPackages}/$id/release',
        data: {
          if (verificationCode != null && verificationCode.isNotEmpty)
            'verification_code': verificationCode,
        },
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  Future<ApiResult<List<Delivery>>> listReceiverRegional({
    List<DeliveryStatus>? statuses,
    int? perPage,
  }) {
    return _listRegional(
      ApiEndpoints.receiverRegional,
      statuses: statuses,
      perPage: perPage,
    );
  }

  Future<ApiResult<List<Delivery>>> listManagerRegional({
    List<DeliveryStatus>? statuses,
    int? perPage,
  }) {
    return _listRegional(
      ApiEndpoints.managerRegional,
      statuses: statuses,
      perPage: perPage,
    );
  }

  Future<ApiResult<List<Delivery>>> _listRegional(
    String endpoint, {
    List<DeliveryStatus>? statuses,
    int? perPage,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        endpoint,
        queryParameters: {
          if (statuses != null && statuses.isNotEmpty)
            'status': statuses.map((s) => s.name).join(','),
          if (perPage != null) 'per_page': perPage,
        },
      );

      final data = _extractData(response);
      return _extractList(data, Delivery.fromJson);
    });
  }

  Future<ApiResult<Delivery>> assignRegionalDispatcher(int id) {
    return _assignRegionalDispatcher(ApiEndpoints.receiverRegional, id);
  }

  Future<ApiResult<Delivery>> assignManagerRegionalDispatcher(int id) {
    return _assignRegionalDispatcher(ApiEndpoints.managerRegional, id);
  }

  Future<ApiResult<Delivery>> _assignRegionalDispatcher(
    String endpoint,
    int id,
  ) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '$endpoint/$id/assign',
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  Future<ApiResult<Delivery>> dispatchRegionalProvider(
    int id, {
    required String providerName,
    required String providerType,
    String? ticketNumber,
    required String routeFrom,
    required String routeTo,
    double? transportFare,
    String? notes,
  }) {
    return _dispatchRegionalProvider(
      ApiEndpoints.receiverRegional,
      id,
      providerName: providerName,
      providerType: providerType,
      ticketNumber: ticketNumber,
      routeFrom: routeFrom,
      routeTo: routeTo,
      transportFare: transportFare,
      notes: notes,
    );
  }

  Future<ApiResult<Delivery>> dispatchManagerRegionalProvider(
    int id, {
    required String providerName,
    required String providerType,
    String? ticketNumber,
    required String routeFrom,
    required String routeTo,
    double? transportFare,
    String? notes,
  }) {
    return _dispatchRegionalProvider(
      ApiEndpoints.managerRegional,
      id,
      providerName: providerName,
      providerType: providerType,
      ticketNumber: ticketNumber,
      routeFrom: routeFrom,
      routeTo: routeTo,
      transportFare: transportFare,
      notes: notes,
    );
  }

  Future<ApiResult<Delivery>> _dispatchRegionalProvider(
    String endpoint,
    int id, {
    required String providerName,
    required String providerType,
    String? ticketNumber,
    required String routeFrom,
    required String routeTo,
    double? transportFare,
    String? notes,
  }) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '$endpoint/$id/dispatch',
        data: {
          'provider_name': providerName,
          'provider_type': providerType,
          if (ticketNumber != null && ticketNumber.trim().isNotEmpty)
            'ticket_number': ticketNumber.trim(),
          'route_from': routeFrom,
          'route_to': routeTo,
          if (transportFare != null) 'transport_fare': transportFare,
          if (notes != null && notes.isNotEmpty) 'notes': notes,
        },
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  Future<ApiResult<Delivery>> confirmRegionalArrival(int id) {
    return _confirmRegionalArrival(ApiEndpoints.receiverRegional, id);
  }

  Future<ApiResult<Delivery>> confirmManagerRegionalArrival(int id) {
    return _confirmRegionalArrival(ApiEndpoints.managerRegional, id);
  }

  Future<ApiResult<Delivery>> _confirmRegionalArrival(
    String endpoint,
    int id,
  ) {
    return ApiResult.guard(() async {
      final response = await _dio.post<Map<String, dynamic>>(
        '$endpoint/$id/confirm-arrival',
      );
      return Delivery.fromJson(_extractData(response));
    });
  }

  // ─── Envelope helpers ─────────────────────────────────────
  Map<String, dynamic> _extractData(Response<Map<String, dynamic>> response) {
    final body = response.data;
    if (body == null) throw StateError('Empty response body');
    final data = body['data'];
    if (data is! Map<String, dynamic>) {
      throw StateError('Unexpected envelope shape: $body');
    }
    return data;
  }

  List<T> _extractList<T>(
    Map<String, dynamic> data,
    T Function(Map<String, dynamic> json) itemFromJson,
  ) {
    final raw = data['data'] ?? data;
    if (raw is! List) {
      throw StateError('Expected list in data, got ${raw.runtimeType}');
    }
    return raw
        .whereType<Map>()
        .map((j) => itemFromJson(Map<String, dynamic>.from(j)))
        .toList(growable: false);
  }
}
