import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:unwind/state/subscription.dart';

void main() {
  test('3-Minuten-Reset is locked on free and unlocked on paid', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(subscriptionProvider), SubscriptionTier.free);
    expect(
        container.read(canUseProvider(PaidFeature.threeMinuteReset)), isFalse);

    container.read(subscriptionProvider.notifier).toggle();
    expect(
        container.read(canUseProvider(PaidFeature.threeMinuteReset)), isTrue);
  });

  test('starting the free trial switches to paid', () async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(subscriptionProvider.notifier).startFreeTrial();
    expect(container.read(subscriptionProvider), SubscriptionTier.paid);
  });
}
