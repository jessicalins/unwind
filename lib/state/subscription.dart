import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The user's subscription tier. This is the single source of truth for
/// free vs. paid. To connect real in-app purchases later, replace the body of
/// [SubscriptionNotifier] (e.g. listen to the store's purchase stream and set
/// `state` from the active entitlement) – nothing else needs to change.
enum SubscriptionTier { free, paid }

/// Every feature that can be gated. Add new paid-only features here.
enum PaidFeature {
  /// "3-Minuten-Reset": Kurz einchecken → Vorschlag → Sanfte Aktivierung → Stimmung.
  threeMinuteReset,
}

/// Which tier unlocks which feature. Kept in one table so gating rules live in
/// exactly one place.
const Map<PaidFeature, SubscriptionTier> _requiredTier = {
  PaidFeature.threeMinuteReset: SubscriptionTier.paid,
};

class SubscriptionNotifier extends Notifier<SubscriptionTier> {
  @override
  SubscriptionTier build() => SubscriptionTier.free;

  void setTier(SubscriptionTier tier) => state = tier;

  void toggle() => state = state == SubscriptionTier.free
      ? SubscriptionTier.paid
      : SubscriptionTier.free;

  /// Called by the paywall's "Kostenlos testen" button. No real payment yet.
  Future<void> startFreeTrial() async => state = SubscriptionTier.paid;
}

final subscriptionProvider =
    NotifierProvider<SubscriptionNotifier, SubscriptionTier>(
        SubscriptionNotifier.new);

/// `ref.watch(canUseProvider(PaidFeature.x))` → rebuilds when the tier changes.
final canUseProvider = Provider.family<bool, PaidFeature>((ref, feature) {
  final tier = ref.watch(subscriptionProvider);
  return tier.index >= _requiredTier[feature]!.index;
});
