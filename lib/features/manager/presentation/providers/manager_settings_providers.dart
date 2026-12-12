import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../data/models/manager_delivery_pricing.dart';
import '../../../../data/models/payment_method.dart';
import '../../../../data/models/setting.dart';
import '../../../../shared/providers/repository_providers.dart';

final managerOperationalSettingsProvider =
    FutureProvider<Map<String, List<Setting>>>((ref) async {
  final repository = ref.watch(managerSettingsRepositoryProvider);
  final result = await repository.listOperationalSettings();
  return result.fold(
    onSuccess: (settings) => settings,
    onFailure: (failure) => throw failure,
  );
});

final managerDeliveryPricingProvider =
    FutureProvider<ManagerDeliveryPricing>((ref) async {
  final repository = ref.watch(managerSettingsRepositoryProvider);
  final result = await repository.getDeliveryPricing();
  return result.fold(
    onSuccess: (pricing) => pricing,
    onFailure: (failure) => throw failure,
  );
});

/// All payment methods — system (ClickPesa) and custom, in display order.
final managerPaymentMethodsProvider =
    FutureProvider<List<PaymentMethod>>((ref) async {
  final repository = ref.watch(managerPaymentMethodRepositoryProvider);
  final result = await repository.list();
  return result.fold(
    onSuccess: (methods) => methods,
    onFailure: (failure) => throw failure,
  );
});
