import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../routing/routes.dart';
import '../../shared/assets.dart';
import '../../shared/widgets/buttons.dart';
import '../../state/subscription.dart';
import '../../theme/tokens.dart';

enum _Plan { yearly, monthly }

/// "Premium-Trigger-Screen": 7-day free trial offer. Shown when a free user
/// opens a paid feature. "Kostenlos testen" switches the app to paid (no real
/// payment yet) and continues into the feature.
class PaywallScreen extends ConsumerStatefulWidget {
  const PaywallScreen({super.key});

  @override
  ConsumerState<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends ConsumerState<PaywallScreen> {
  _Plan _plan = _Plan.yearly;

  Future<void> _startTrial() async {
    final router = GoRouter.of(context);
    await ref.read(subscriptionProvider.notifier).startFreeTrial();
    if (!mounted) return;
    Navigator.of(context).pop();
    // Trial started → back to the main screen.
    router.go(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: top + 312,
              child: Stack(
                children: [
                  Positioned(
                    top: top + 5,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Image.asset(UnwindImages.gift,
                          width: 232, height: 232),
                    ),
                  ),
                  Positioned(
                    top: top + 12,
                    left: 37,
                    child: CloseCircleButton(
                        onPressed: () => Navigator.of(context).pop()),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 22,
                    child: Text(
                      '7 Tage kostenlos',
                      style: UnwindText.displayL,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              color: UnwindColors.premiumBanner,
              padding: const EdgeInsets.fromLTRB(23, 18, 23, 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _Badge(
                    label: 'Zeitlich begrenztes Angebot',
                    padding: EdgeInsets.symmetric(horizontal: 20),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Hol dir Unwind Premium heute für 0 €,\n'
                    'wenn du deine Testphase jetzt startest.',
                    style: UnwindText.headingM.copyWith(
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Wir wissen: Abschalten braucht Zeit.\n'
                    'Starte ganz entspannt mit 7 Tagen kostenlos.',
                    style: UnwindText.bodyM.copyWith(height: 22 / 16),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: [
                  _PlanCard(
                    selected: _plan == _Plan.yearly,
                    onTap: () => setState(() => _plan = _Plan.yearly),
                    badge: '7-tägige kostenlose Testphase',
                    title: 'Jährlich',
                    price: '4,99 € / Monat',
                    detail: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '95,88 €',
                            style: UnwindText.bodyS.copyWith(
                              color: UnwindColors.textTertiary,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                          TextSpan(
                            text: '  59,88 € / Jahr',
                            style: UnwindText.bodyS.copyWith(
                              color: UnwindColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  _PlanCard(
                    selected: _plan == _Plan.monthly,
                    onTap: () => setState(() => _plan = _Plan.monthly),
                    title: 'Monatlich',
                    price: '4,99 € / Monat',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 56),
            PillButton(label: 'Kostenlos testen', onPressed: _startTrial),
            const SizedBox(height: 64),
            Text(
              '7 Tage kostenlos, danach 4,99 € / Monat.\nJederzeit kündbar.',
              style: UnwindText.caption.copyWith(fontSize: 11.5),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: MediaQuery.paddingOf(context).bottom + 30),
          ],
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(
      {required this.label,
      this.padding = const EdgeInsets.symmetric(horizontal: 18)});

  final String label;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20,
      padding: padding,
      decoration: BoxDecoration(
        color: UnwindColors.accentSage,
        borderRadius: BorderRadius.circular(UnwindRadii.chip),
      ),
      child: Center(
        widthFactor: 1,
        child: Text(label,
            style: UnwindText.metaXS
                .copyWith(fontWeight: FontWeight.w400, height: 1)),
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.selected,
    required this.onTap,
    required this.title,
    required this.price,
    this.badge,
    this.detail,
  });

  final bool selected;
  final VoidCallback onTap;
  final String title;
  final String price;
  final String? badge;
  final Widget? detail;

  @override
  Widget build(BuildContext context) {
    final bold =
        UnwindText.bodyS.copyWith(fontWeight: FontWeight.w700, fontSize: 14.5);
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(16, detail == null ? 12 : 13, 18, 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(UnwindRadii.cardSmall),
              border: Border.all(
                color: selected
                    ? UnwindColors.textPrimary
                    : UnwindColors.textSecondary,
                width: selected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: bold),
                      if (detail != null) ...[
                        const SizedBox(height: 14),
                        detail!
                      ],
                    ],
                  ),
                ),
                Text(price, style: bold),
              ],
            ),
          ),
          if (badge != null)
            Positioned(
              top: -9,
              right: 54,
              child: _Badge(label: badge!),
            ),
        ],
      ),
    );
  }
}
