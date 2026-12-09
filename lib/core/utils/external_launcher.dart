import 'package:url_launcher/url_launcher.dart';

/// Helpers for handing the rider off to external apps (maps, dialer).
///
/// Every function returns `true` when the URL was handed to the OS and
/// `false` when no handler is available or launching failed — callers
/// should surface a snackbar in that case.

/// Opens turn-by-turn directions to [latitude]/[longitude] (preferred)
/// or to a free-text [address] in Google Maps.
///
/// Coordinates are used verbatim so the rider lands on the exact pin the
/// distributor recorded, not a geocoded approximation of the address.
Future<bool> launchGoogleMapsDirections({
  double? latitude,
  double? longitude,
  String? address,
}) async {
  final String url;

  if (latitude != null && longitude != null) {
    url =
        'https://www.google.com/maps/dir/?api=1&destination=$latitude,$longitude';
  } else if (address != null && address.trim().isNotEmpty) {
    url =
        'https://www.google.com/maps/dir/?api=1&destination=${Uri.encodeComponent(address.trim())}';
  } else {
    return false;
  }

  return _launchExternal(url);
}

/// Opens the phone dialer with [phoneNumber] pre-filled. The number is
/// stripped to digits and `+` so values like "+255 7XX XXX XXX" dial
/// correctly.
Future<bool> launchPhoneCall(String phoneNumber) async {
  final normalized = phoneNumber.replaceAll(RegExp(r'[^\d+]'), '');
  if (normalized.isEmpty) return false;
  return _launchExternal('tel:$normalized');
}

Future<bool> _launchExternal(String url) async {
  final uri = Uri.parse(url);
  if (!await canLaunchUrl(uri)) return false;
  return launchUrl(uri, mode: LaunchMode.externalApplication);
}
