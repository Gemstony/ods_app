import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/utils/branch_operating_hours.dart';
import 'package:ods_app/data/models/branch.dart';

Branch _branch({
  int id = 1,
  double latitude = -6.8,
  double longitude = 39.2,
  Map<String, dynamic>? operatingHours,
}) =>
    Branch(
      id: id,
      name: 'Branch $id',
      code: 'B$id',
      address: 'Address $id',
      latitude: latitude,
      longitude: longitude,
      operatingHours: operatingHours,
      status: BranchStatus.active,
    );

void main() {
  const hours = {
    'monday': {'active': true, 'open': '09:00', 'close': '17:00'},
  };

  test('allows requests during active hours and closes at the end time', () {
    final branch = _branch(operatingHours: hours);

    expect(
      BranchOperatingHours.acceptsRequests(
        branch,
        now: DateTime(2026, 7, 6, 9),
      ),
      isTrue,
    );
    expect(
      BranchOperatingHours.acceptsRequests(
        branch,
        now: DateTime(2026, 7, 6, 16, 59),
      ),
      isTrue,
    );
    expect(
      BranchOperatingHours.acceptsRequests(
        branch,
        now: DateTime(2026, 7, 6, 17),
      ),
      isFalse,
    );
  });

  test('rejects requests on an inactive day or outside the daily window', () {
    final branch = _branch(operatingHours: hours);

    expect(
      BranchOperatingHours.acceptsRequests(
        branch,
        now: DateTime(2026, 7, 6, 8, 59),
      ),
      isFalse,
    );
    expect(
      BranchOperatingHours.acceptsRequests(
        branch,
        now: DateTime(2026, 7, 7, 10),
      ),
      isFalse,
    );
  });

  test('keeps branches without a configured schedule unrestricted', () {
    expect(BranchOperatingHours.acceptsRequests(_branch()), isTrue);
    expect(BranchOperatingHours.acceptsRequests(null), isTrue);
  });

  test('malformed configured hours fail closed', () {
    final branch = _branch(
      operatingHours: const {
        'monday': {'active': true, 'open': 'late', 'close': '17:00'},
      },
    );

    expect(
      BranchOperatingHours.acceptsRequests(
        branch,
        now: DateTime(2026, 7, 6, 10),
      ),
      isFalse,
    );

    final reversed = _branch(
      operatingHours: const {
        'monday': {'active': true, 'open': '18:00', 'close': '09:00'},
      },
    );
    expect(
      BranchOperatingHours.acceptsRequests(
        reversed,
        now: DateTime(2026, 7, 6, 10),
      ),
      isFalse,
    );
    expect(BranchOperatingHours.hoursForDay(reversed, 'monday'), 'Closed');
  });

  test('chooses the closest branch for personal pickup availability', () {
    final nearby = _branch(id: 2, latitude: -6.8, longitude: 39.2);
    final far = _branch(id: 3, latitude: -7.2, longitude: 39.8);

    expect(
      BranchOperatingHours.nearestBranch(
        [far, nearby],
        latitude: -6.801,
        longitude: 39.201,
      )?.id,
      nearby.id,
    );
  });
}
