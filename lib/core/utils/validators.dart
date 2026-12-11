import 'package:ods_app/l10n/messages.dart';
/// Stateless validators for user input. Return `null` on success, or a
/// user-facing error string on failure — the exact signature Flutter's
/// `TextFormField.validator` expects.
///
/// All regexes are compiled once as top-level constants, not recompiled per
/// call, and are scoped to Tanzania where applicable (Phase 0 decision).
class Validators {
  Validators._();

  // ─── Compiled patterns ───────────────────────────────────────────

  static final _email = RegExp(
    r'^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$',
  );

  /// Tanzania phone: accept `+255XXXXXXXXX`, `255XXXXXXXXX`, `0XXXXXXXXX`.
  /// Local mobile starts with 6 or 7 (M-Pesa/Tigo/Airtel range).
  static final _tzPhone = RegExp(
    r'^(?:\+?255|0)(?:6[1-9]|7[1-9])\d{7}$',
  );

  /// NIDA: exactly 20 digits.
  static final _nida = RegExp(r'^\d{20}$');

  /// Tanzania plate: 1–3 leading letters, 3 digits, 0–3 trailing letters.
  /// Covers both standard formats (`ABC123`, `ABC123D`) and the T-prefixed
  /// format (`T123ABC`). Case-insensitive.
  static final _plateTz = RegExp(
    r'^[A-Z]{1,3}\d{3}[A-Z]{0,3}$',
    caseSensitive: false,
  );
  // ─── Text ────────────────────────────────────────────────────────

  static String? required(String? value, {String? label}) {
    if (value == null || value.trim().isEmpty) {
      return messages.isRequired(label ?? messages.thisField);
    }
    return null;
  }

  static String? minLength(String? value, int min, {String? label}) {
    final v = value?.trim() ?? '';
    if (v.length < min) {
      return messages.mustBeAtLeastCharacters(label ?? messages.thisField, min);
    }
    return null;
  }

  static String? maxLength(String? value, int max, {String? label}) {
    final v = value?.trim() ?? '';
    if (v.length > max) {
      return messages.mustBeAtMostCharacters(label ?? messages.thisField, max);
    }
    return null;
  }

  // ─── Formats ─────────────────────────────────────────────────────

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return messages.emailIsRequired;
    }
    if (!_email.hasMatch(value.trim())) {
      return messages.enterAValidEmailAddress;
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return messages.phoneNumberIsRequired;
    }
    // Strip spaces and dashes for friendlier input.
    final normalized = value.replaceAll(RegExp(r'[\s\-]'), '');
    if (!_tzPhone.hasMatch(normalized)) {
      return messages.enterAValidTanzaniaPhoneNumberEG0712;
    }
    return null;
  }

  static String? nida(String? value) {
    if (value == null || value.trim().isEmpty) {
      return messages.nidaNumberIsRequired;
    }
    if (!_nida.hasMatch(value.trim())) {
      return messages.nidaNumberMustBeExactly20Digits;
    }
    return null;
  }

  static String? plateNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return messages.plateNumberIsRequired;
    }
    if (!_plateTz.hasMatch(value.trim())) {
      return messages.enterAValidPlateNumberEGAbc123Or;
    }
    return null;
  }

  // ─── Passwords ───────────────────────────────────────────────────

  static String? password(String? value, {int minLength = 8}) {
    if (value == null || value.isEmpty) {
      return messages.passwordIsRequired;
    }
    if (value.length < minLength) {
      return messages.passwordMustBeAtLeastCharacters(minLength);
    }
    return null;
  }

  static String? confirmPassword(String? value, String? original) {
    if (value != original) {
      return messages.passwordsDoNotMatch;
    }
    return null;
  }
}