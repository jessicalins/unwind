import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Static content shown in the Figma designs.
abstract final class MockData {
  static const userName = 'Luma';
  static const weekdays = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'];
  static const completedDayIndex = 3; // "Do" is checked in the design
  static const recentHelpers = ['Sport', 'Freunde', 'Frische Luft'];
  static const reflectionOptions = [
    'Sport', 'Pause', 'Frische Luft', 'Freunde', //
    'Lesen', 'Musik', 'Journaling', 'Ruhe',
  ];
  static const preselectedReflection = {'Sport', 'Frische Luft', 'Freunde'};
}

/// Text typed on "Gedanken abladen", kept until "Speichern und beenden".
final journalDraftProvider = StateProvider<String>((ref) => '');

/// "Für morgen geparkt" list. Starts empty; filled when the user saves a
/// journal entry, edited on "Für morgen bearbeiten".
class ParkedItemsNotifier extends Notifier<List<String>> {
  @override
  List<String> build() => const [];

  void replaceAll(List<String> items) => state = items;

  /// Each non-empty line of [text] becomes one item (leading "-", "•", "*"
  /// or "1." are stripped). Returns how many items were added.
  int addFromText(String text) {
    final items = [
      for (final line in text.split('\n'))
        line.trim().replaceFirst(RegExp(r'^([-•*]|\d+[.)])\s*'), '').trim(),
    ].where((e) => e.isNotEmpty).toList();
    if (items.isNotEmpty) state = [...state, ...items];
    return items.length;
  }
}

final parkedItemsProvider = NotifierProvider<ParkedItemsNotifier, List<String>>(
    ParkedItemsNotifier.new);
