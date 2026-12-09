import 'package:flutter/services.dart';

/// Allows the characters and maximum length used by the supported Tanzania
/// local and international phone formats. Validation still checks the number.
final List<TextInputFormatter> tanzaniaPhoneInputFormatters = [
  FilteringTextInputFormatter.allow(RegExp(r'[0-9+\s-]')),
  LengthLimitingTextInputFormatter(16),
];
