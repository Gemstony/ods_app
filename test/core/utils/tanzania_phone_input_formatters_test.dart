import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ods_app/core/utils/tanzania_phone_input_formatters.dart';

void main() {
  test('allows Tanzania phone characters and strips unsupported characters',
      () {
    final result = tanzaniaPhoneInputFormatters.first.formatEditUpdate(
      TextEditingValue.empty,
      const TextEditingValue(text: '+255 712-345-678x'),
    );

    expect(result.text, '+255 712-345-678');
  });

  test('limits the phone input to the supported display length', () {
    final result = tanzaniaPhoneInputFormatters.last.formatEditUpdate(
      TextEditingValue.empty,
      const TextEditingValue(text: '+2557123456789999'),
    );

    expect(result.text, '+255712345678999');
  });
}
