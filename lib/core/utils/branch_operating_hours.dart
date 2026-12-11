import 'dart:math' as math;

import 'package:ods_app/l10n/messages.dart';
import '../../data/models/branch.dart';

/// Frontend view of a branch's configured request schedule.
///
/// The API uses Africa/Dar_es_Salaam. Tanzania has a fixed UTC+3 offset, so
/// using UTC plus three hours keeps availability consistent even if a device's
/// local timezone is configured differently.
class BranchOperatingHours {
  static List<(String, String)> get days => <(String, String)>[
    ('monday', messages.monday),
    ('tuesday', messages.tuesday),
    ('wednesday', messages.wednesday),
    ('thursday', messages.thursday),
    ('friday', messages.friday),
    ('saturday', messages.saturday),
    ('sunday', messages.sunday),
  ];

  static DateTime tanzaniaNow() =>
      DateTime.now().toUtc().add(const Duration(hours: 3));

  static bool isConfigured(Branch? branch) {
    final hours = branch?.operatingHours;
    return hours != null && hours.isNotEmpty;
  }

  /// Branches with no schedule remain unrestricted for backward compatibility.
  static bool acceptsRequests(Branch? branch, {DateTime? now}) {
    if (!isConfigured(branch)) return true;

    final time = now ?? tanzaniaNow();
    final key = days[time.weekday - 1].$1;
    final hours = _dayHours(branch!.operatingHours?[key]);
    if (hours == null || !_isActive(hours)) return false;

    final opensAt = _minutes(hours['open']);
    final closesAt = _minutes(hours['close']);
    if (opensAt == null || closesAt == null || opensAt >= closesAt) {
      return false;
    }

    final currentMinutes = time.hour * 60 + time.minute;
    return currentMinutes >= opensAt && currentMinutes < closesAt;
  }

  static String hoursForDay(Branch? branch, String day) {
    final hours = _dayHours(branch?.operatingHours?[day]);
    if (hours == null || !_isActive(hours)) return messages.closed;

    final open = hours['open'];
    final close = hours['close'];
    if (_minutes(open) == null || _minutes(close) == null) return messages.closed;
    return '$open - $close';
  }

  static String statusMessage(Branch? branch, {DateTime? now}) {
    if (branch == null) return messages.officeScheduleIsUnavailable;
    if (!isConfigured(branch)) {
      return messages.noScheduleIsSetRequestsAreCurrentlyUnrestricted;
    }

    final time = now ?? tanzaniaNow();
    if (acceptsRequests(branch, now: time)) {
      final key = days[time.weekday - 1].$1;
      final hours = _dayHours(branch.operatingHours?[key])!;
      return messages.requestsAreAvailableNowUntil(hours['close']);
    }

    final todayKey = days[time.weekday - 1].$1;
    final today = _dayHours(branch.operatingHours?[todayKey]);
    if (today != null && _isActive(today)) {
      final opensAt = _minutes(today['open']);
      if (opensAt != null && time.hour * 60 + time.minute < opensAt) {
        return messages.requestsOpenTodayAt(today['open']);
      }
    }

    for (var offset = 1; offset <= days.length; offset++) {
      final day = time.add(Duration(days: offset));
      final key = days[day.weekday - 1].$1;
      final hours = _dayHours(branch.operatingHours?[key]);
      if (hours != null && _isActive(hours)) {
        final label = days[day.weekday - 1].$2;
        return messages.requestsNextOpenAt(label, hours['open']);
      }
    }

    return messages.thisOfficeIsClosedAllWeekRequestsAreUnavailable;
  }

  /// Uses the same nearest-active-branch policy as the delivery API for
  /// Send requests created from a distributor's personal pickup location.
  static Branch? nearestBranch(
    Iterable<Branch> branches, {
    required double latitude,
    required double longitude,
  }) {
    Branch? nearest;
    var nearestDistance = double.infinity;

    for (final branch in branches) {
      final distance = _distanceKm(
        latitude,
        longitude,
        branch.latitude,
        branch.longitude,
      );
      if (distance < nearestDistance) {
        nearest = branch;
        nearestDistance = distance;
      }
    }

    return nearest;
  }

  static Map<String, dynamic>? _dayHours(dynamic value) {
    if (value is! Map) return null;
    return value.map((key, value) => MapEntry(key.toString(), value));
  }

  static bool _isActive(Map<String, dynamic> hours) {
    final active = hours['active'];
    if (active != null &&
        active != true &&
        active != 1 &&
        active != '1' &&
        active != 'true') {
      return false;
    }
    final opensAt = _minutes(hours['open']);
    final closesAt = _minutes(hours['close']);
    return opensAt != null && closesAt != null && opensAt < closesAt;
  }

  static int? _minutes(dynamic value) {
    if (value is! String) return null;
    final match = RegExp(r'^([01]\d|2[0-3]):([0-5]\d)$').firstMatch(value);
    if (match == null) return null;
    return int.parse(match.group(1)!) * 60 + int.parse(match.group(2)!);
  }

  static double _distanceKm(
    double latitude1,
    double longitude1,
    double latitude2,
    double longitude2,
  ) {
    final lat1 = _radians(latitude1);
    final lat2 = _radians(latitude2);
    final deltaLat = _radians(latitude2 - latitude1);
    final deltaLng = _radians(longitude2 - longitude1);
    final a = _square(math.sin(deltaLat / 2)) +
        math.cos(lat1) * math.cos(lat2) * _square(math.sin(deltaLng / 2));
    final clamped = a.clamp(0.0, 1.0).toDouble();
    return 6371 * 2 * math.atan2(math.sqrt(clamped), math.sqrt(1 - clamped));
  }

  static double _radians(double degrees) => degrees * math.pi / 180;

  static double _square(double value) => value * value;
}
