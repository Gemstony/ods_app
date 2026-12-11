import 'dart:ui' show Locale;

import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/data/models/delivery.dart';
import 'package:ods_app/data/models/delivery_item.dart';
import 'package:ods_app/data/models/dispatcher_ticket.dart';
import 'package:ods_app/features/receiver/presentation/pdf/regional_manifest_pdf.dart';
import 'package:ods_app/l10n/app_localizations.dart';

Delivery _regionalDelivery({
  int id = 1,
  String trackingId = 'ODS-REG-1',
  DeliveryStatus status = DeliveryStatus.batched,
  DispatcherTicket? ticket,
  List<DeliveryItem>? items,
}) {
  return Delivery(
    id: id,
    trackingId: trackingId,
    distributorId: 42,
    distributorName: 'Asha Distributor',
    distributorPhone: '0712345678',
    serviceType: ServiceType.regional,
    status: status,
    rawStatus: status.name,
    discountAmount: 0,
    currency: 'TZS',
    totalAmount: 5500,
    odsDeliveryFee: 2000,
    busCargoFare: 3500,
    pickupBranchName: 'Kariakoo Branch',
    recipientName: 'Neema Recipient',
    recipientPhone: '0762345678',
    destinationRegion: 'Arusha',
    destinationDistrict: 'Arusha City',
    destinationBusStop: 'Nairobi Road Station',
    notes: 'Fragile — keep upright',
    items: items,
    dispatcherTicket: ticket,
    createdAt: DateTime.utc(2026, 12, 10, 8, 30),
  );
}

DispatcherTicket _ticket() {
  return DispatcherTicket(
    id: 100,
    deliveryId: 1,
    dispatcherId: 24,
    providerName: 'Kilimanjaro Express',
    providerType: 'bus',
    ticketNumber: 'TKT-1234',
    routeFrom: 'Dar es Salaam',
    routeTo: 'Arusha',
    transportFare: 3500,
    currency: 'TZS',
    issuedAt: DateTime.utc(2026, 12, 10, 9, 0),
  );
}

void main() {
  final l10nEn = lookupAppLocalizations(const Locale('en'));
  final l10nSw = lookupAppLocalizations(const Locale('sw'));

  test('builds a valid PDF for selected deliveries', () async {
    final bytes = await RegionalManifestPdf.build(
      deliveries: [
        _regionalDelivery(
          id: 1,
          trackingId: 'ODS-REG-1',
          items: const [
            DeliveryItem(
              id: 1,
              deliveryId: 1,
              sortOrder: 0,
              exgoOrderId: 'EXGO-9982',
            ),
            DeliveryItem(
              id: 2,
              deliveryId: 1,
              sortOrder: 1,
              productName: 'Herbal pack',
              productCode: 'HP-12',
              quantity: 2,
            ),
          ],
        ),
        _regionalDelivery(id: 2, trackingId: 'ODS-REG-2'),
      ],
      l10n: l10nEn,
      branchName: 'Kariakoo Branch',
      generatedBy: 'Test Manager',
    );

    expect(bytes, isNotEmpty);
    expect(String.fromCharCodes(bytes.sublist(0, 5)), '%PDF-');
  });

  test('handles minimal deliveries and a dispatched ticket', () async {
    final sparse = Delivery(
      id: 3,
      trackingId: 'ODS-REG-3',
      distributorId: 42,
      serviceType: ServiceType.regional,
      status: DeliveryStatus.dispatched,
      rawStatus: 'dispatched',
      discountAmount: 0,
      currency: 'TZS',
      dispatcherTicket: _ticket(),
    );

    final bytes = await RegionalManifestPdf.build(
      deliveries: [sparse],
      l10n: l10nEn,
    );

    expect(String.fromCharCodes(bytes.sublist(0, 5)), '%PDF-');
  });

  test('builds under the Swahili locale', () async {
    final bytes = await RegionalManifestPdf.build(
      deliveries: [_regionalDelivery()],
      l10n: l10nSw,
    );

    expect(String.fromCharCodes(bytes.sublist(0, 5)), '%PDF-');
  });
}
