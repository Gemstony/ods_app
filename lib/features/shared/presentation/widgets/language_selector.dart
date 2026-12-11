import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/messages.dart';
import '../../../../shared/providers/locale_provider.dart';

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return PopupMenuButton<Locale>(
      tooltip: l10n.language,
      initialValue: ref.watch(localeProvider),
      onSelected: ref.read(localeProvider.notifier).select,
      itemBuilder: (_) => [
        PopupMenuItem(value: const Locale('sw'), child: Text(l10n.kiswahili)),
        PopupMenuItem(value: const Locale('en'), child: Text(l10n.english)),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.language),
          const SizedBox(width: 8),
          Text(l10n.language),
          const Icon(Icons.arrow_drop_down),
        ]),
      ),
    );
  }
}
