import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unwind/data/mock_data.dart';

void main() {
  test('parked list starts empty and fills from journal lines', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(c.read(parkedItemsProvider), isEmpty);

    final added = c
        .read(parkedItemsProvider.notifier)
        .addFromText('- Präsentation fertig\n\n• E-Mail an Anna\n1. Termin');
    expect(added, 3);
    expect(c.read(parkedItemsProvider),
        ['Präsentation fertig', 'E-Mail an Anna', 'Termin']);

    expect(c.read(parkedItemsProvider.notifier).addFromText('   \n'), 0);
    expect(c.read(parkedItemsProvider), hasLength(3));
  });
}
