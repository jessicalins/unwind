/// All route paths in one place.
abstract final class Routes {
  static const home = '/';
  static const loslassen = '/loslassen';
  static const uebung = '/loslassen/uebung';
  static const uebungFertig = '/loslassen/uebung/fertig';

  // Paid-only "3-Minuten-Reset" flow (gated in router.dart).
  static const reset = '/loslassen/reset';
  static const resetVorschlag = '/loslassen/reset/vorschlag';
  static const resetAktivierung = '/loslassen/reset/aktivierung';
  static const resetFertig = '/loslassen/reset/fertig';

  static const gedanken = '/gedanken';
  static const gedankenReflexion = '/gedanken/reflexion';
  static const morgenBearbeiten = '/morgen';

  static const du = '/du';
  static const einstellungen = '/einstellungen';

  /// Paywall ("Premium-Trigger-Screen"), shown full screen without tab bar.
  static const premium = '/premium';
}
