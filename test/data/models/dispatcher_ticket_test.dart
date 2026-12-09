import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/data/models/dispatcher_ticket.dart';

void main() {
  test('parses a dispatch ticket without a ticket number', () {
    final ticket = DispatcherTicket.fromJson({
      'id': 10,
      'delivery_id': 20,
      'dispatcher_id': 30,
      'provider_name': 'Kilimanjaro Express',
      'provider_type': 'bus',
      'ticket_number': null,
      'route_from': 'Dar es Salaam',
      'route_to': 'Arusha',
      'transport_fare': null,
      'currency': 'TZS',
      'issued_at': null,
      'provider_confirmed_at': null,
      'provider_confirmed_by': null,
      'ticket_image_path': null,
      'notes': null,
      'dispatcher': null,
      'created_at': null,
      'updated_at': null,
    });

    expect(ticket.ticketNumber, isNull);
    expect(ticket.toJson()['ticket_number'], isNull);
  });
}
