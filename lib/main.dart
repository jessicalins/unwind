import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'routing/router.dart';
import 'theme/app_theme.dart';
import 'theme/tokens.dart';

const _phoneWidth = 430.0; // Figma frame width
const _phoneFrameBreakpoint = 600.0;

void main() => runApp(const ProviderScope(child: UnwindApp()));

class UnwindApp extends ConsumerWidget {
  const UnwindApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Unwind',
      debugShowCheckedModeBanner: false,
      theme: buildUnwindTheme(),
      routerConfig: ref.watch(routerProvider),
      builder: (context, child) {
        // On web/desktop there is no status bar; reserve the 54 px the iPhone
        // frames in Figma use so layouts line up with the designs.
        final mq = MediaQuery.of(context);
        final withInset = mq.padding.top > 0
            ? mq
            : mq.copyWith(padding: mq.padding.copyWith(top: 54));
        final app = child!;
        // Wide browser/desktop windows: show the app at the Figma phone width
        // instead of stretching it across the screen.
        if (mq.size.width <= _phoneFrameBreakpoint) {
          return MediaQuery(data: withInset, child: app);
        }
        return ColoredBox(
          color: UnwindColors.surfaceSageDark,
          child: Center(
            child: ClipRect(
              child: SizedBox(
                width: _phoneWidth,
                child: MediaQuery(
                  data: withInset.copyWith(
                    size: Size(_phoneWidth, mq.size.height),
                  ),
                  child: app,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
