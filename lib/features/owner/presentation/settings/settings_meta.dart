import 'package:ods_app/l10n/messages.dart';

/// Flutter-side description of how to render and validate each setting.
///
/// The authoritative source of truth for validation rules is the
/// backend's `SettingsSchema` (5.3). This file mirrors it for UI
/// purposes: how to display, what input type, what range. Adding a new
/// setting requires one entry here plus one in the backend schema — the
/// two files stay in sync by convention.
///
/// Any setting NOT in this map is silently skipped by the settings UI
/// (with a DevTools warning) — adding it here makes it appear.
class SettingMeta {
  final String label;
  final SettingInputType type;
  final String? unit;
  final String? hint;
  final num? min;
  final num? max;

  /// For `dropdown` and `chipList` types: the set of allowed values.
  final List<String>? options;

  const SettingMeta({
    required this.label,
    required this.type,
    this.unit,
    this.hint,
    this.min,
    this.max,
    this.options,
  });
}

enum SettingInputType {
  number, // decimal
  integer,
  bool,
  text,
  dropdown, // single choice from `options`
  chipList, // multi-select from `options`
}

final _schemasByLanguage = <String, Map<String, SettingMeta>>{};

/// Every setting the Owner can edit through the settings UI.
///
/// Keys match the backend `SettingsSchema` exactly.
Map<String, SettingMeta> get settingsMeta => _schemasByLanguage.putIfAbsent(
    messages.localeName, () => Map.unmodifiable(_localizedSchema()));

Map<String, SettingMeta> _localizedSchema() => {
      // ─── Location ────────────────────────────────────────────
      'location.pickup_radius_km': SettingMeta(
        label: messages.pickupRadius,
        type: SettingInputType.number,
        unit: messages.km,
        min: 0,
        max: 500,
        hint: messages.maximumDistanceToConsiderARiderForPickup,
      ),
      'location.location_freshness_minutes': SettingMeta(
        label: messages.locationFreshness,
        type: SettingInputType.integer,
        unit: messages.minutes,
        min: 0,
        max: 120,
        hint: messages.howOldARiderLocationCanBeBeforeIt,
      ),
      'location.assignment_timeout_minutes': SettingMeta(
        label: messages.assignmentTimeout,
        type: SettingInputType.integer,
        unit: messages.minutes,
        min: 1,
        max: 60,
        hint: messages.howLongARiderHasToAcceptAnAssignment,
      ),

      // ─── Batching ────────────────────────────────────────────
      'batching.enabled': SettingMeta(
        label: messages.batchingEnabled,
        type: SettingInputType.bool,
        hint: messages.allowTheSystemToGroupEligibleDeliveriesIntoBatches,
      ),
      'batching.window_minutes': SettingMeta(
        label: messages.batchingWindow,
        type: SettingInputType.integer,
        unit: messages.minutes,
        min: 1,
        max: 120,
        hint: messages.windowForGroupingRegionalDeliveries,
      ),
      'batching.early_closure_minutes': SettingMeta(
        label: messages.earlyClosure,
        type: SettingInputType.integer,
        unit: messages.minutes,
        min: 0,
        max: 60,
        hint: messages.closeABatchEarlyIfNoNewOrdersArrive,
      ),
      'batching.max_batch_size': SettingMeta(
        label: messages.maxBatchSize,
        type: SettingInputType.integer,
        min: 1,
        max: 100,
        hint: messages.maximumNumberOfDeliveriesPerBatch,
      ),

      // ─── Finance ─────────────────────────────────────────────
      'finance.payout_schedule': SettingMeta(
        label: messages.payoutSchedule,
        type: SettingInputType.dropdown,
        options: ['daily', 'weekly', 'biweekly', 'monthly'],
      ),
      'finance.payout_day': SettingMeta(
        label: messages.payoutDay,
        type: SettingInputType.dropdown,
        options: [
          'monday',
          'tuesday',
          'wednesday',
          'thursday',
          'friday',
          'saturday',
          'sunday',
        ],
      ),
      'finance.expense_categories': SettingMeta(
        label: messages.expenseCategories,
        type: SettingInputType.chipList,
        options: [
          'fuel',
          'salary',
          'rent',
          'utilities',
          'supplies',
          'maintenance',
          'transport_provider',
          'other',
        ],
      ),

      // ─── Payments ────────────────────────────────────────────
      // NOTE: `payments.enabled_methods` is intentionally absent — the
      // payment_methods table (managed via the PaymentMethodsCard in the
      // Payments section) is now the source of truth.
      'payments.refund_window_hours': SettingMeta(
        label: messages.refundWindow,
        type: SettingInputType.integer,
        unit: messages.hoursLabel,
        min: 0,
        max: 720,
        hint: messages.timeDuringWhichAPaymentCanBeRefunded,
      ),
      'payments.max_manual_refund_tsh': SettingMeta(
        label: messages.maxManualRefund,
        type: SettingInputType.integer,
        unit: 'TZS',
        min: 0,
        max: 10000000,
        hint: messages.largestManualRefundAManagerCanApprove,
      ),

      // ─── Security ────────────────────────────────────────────
      'security.verification_required_pickup': SettingMeta(
        label: messages.requireCodeAtPickup,
        type: SettingInputType.bool,
        hint: messages.distributorCodeMustBeEnteredAtPickup,
      ),
      'security.verification_required_delivery': SettingMeta(
        label: messages.requireCodeAtDelivery,
        type: SettingInputType.bool,
        hint: messages.recipientCodeMustBeEnteredAtDelivery,
      ),
      'security.max_verification_attempts': SettingMeta(
        label: messages.maxCodeAttempts,
        type: SettingInputType.integer,
        min: 1,
        max: 10,
        hint: messages.wrongCodeAttemptsBeforeCodeExpires,
      ),
      'security.verification_code_ttl_hours': SettingMeta(
        label: messages.codeValidity,
        type: SettingInputType.integer,
        unit: messages.hoursLabel,
        min: 1,
        max: 720,
        hint: messages.howLongAVerificationCodeRemainsValid,
      ),

      // ─── Notifications ───────────────────────────────────────
      'notifications.sms_enabled': SettingMeta(
        label: messages.smsNotifications,
        type: SettingInputType.bool,
        hint: messages.sendSmsViaBeemAfrica,
      ),
      'notifications.push_enabled': SettingMeta(
        label: messages.pushNotifications,
        type: SettingInputType.bool,
        hint: messages.sendPushViaFcm,
      ),
      'notifications.email_enabled': SettingMeta(
        label: messages.emailNotifications,
        type: SettingInputType.bool,
        hint: messages.sendEmailNotifications,
      ),

      // ─── App ─────────────────────────────────────────────────
      'app.min_supported_version': SettingMeta(
        label: messages.minimumAppVersion,
        type: SettingInputType.text,
        hint: messages.clientsOlderThanThisMustUpgradeEG0,
      ),
      'app.play_store_url': SettingMeta(
        label: messages.playStoreUpdateLink,
        type: SettingInputType.text,
        hint: messages.googlePlayUrlOpenedByTheRequiredUpdateScreen,
      ),
      'app.maintenance_mode': SettingMeta(
        label: messages.maintenanceMode,
        type: SettingInputType.bool,
        hint: messages.onlyTheOwnerCanSignInWhileMaintenanceIs,
      ),
      'app.app_name': SettingMeta(
        label: messages.appName,
        type: SettingInputType.text,
        hint: messages.displayedThroughoutTheApp,
      ),
    };

/// Human-readable label for a category key.
String categoryLabel(String category) => switch (category) {
      'location' => messages.location,
      'batching' => messages.batching,
      'finance' => messages.finance,
      'payments' => messages.payments,
      'security' => messages.security,
      'notifications' => messages.notifications,
      'app' => messages.app,
      _ => category[0].toUpperCase() + category.substring(1),
    };

/// Human-readable label for an option value.
String optionLabel(String value) {
  final translated = messages.codeLabel(value);
  return translated == value
      ? value
          .split('_')
          .map((w) => w.isEmpty ? w : w[0].toUpperCase() + w.substring(1))
          .join(' ')
      : translated;
}
