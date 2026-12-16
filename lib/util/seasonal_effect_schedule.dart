/// Picks the seasonal effect for a given date, so "Choose automatically" can be
/// one switch instead of a chore the viewer has to remember four times a year.
///
/// Deliberately restrained (TIVO-DESIGN-PRINCIPLES.md §7 rule 3): when no
/// season calls for an effect, the answer is [none] rather than something
/// invented to fill the gap. `confetti` is never chosen automatically -- it
/// reads as "a thing happened", not "it is April", so it stays a manual choice.
abstract final class SeasonalEffectSchedule {
  /// The stored value meaning "let the calendar decide". A value in the same
  /// list as the effects, never a separate switch.
  static const auto = 'auto';

  static const none = 'none';
  static const snow = 'snow';
  static const fireworks = 'fireworks';
  static const leaves = 'leaves';

  /// The effect that suits [date], using the viewer's own local calendar.
  ///
  /// Holidays win over the season they sit in, so New Year's Eve is fireworks
  /// rather than snow.
  static String effectFor(DateTime date) {
    final m = date.month;
    final d = date.day;

    // New Year, and Independence Day.
    if ((m == 12 && d == 31) || (m == 1 && d == 1)) return fireworks;
    if (m == 7 && d == 4) return fireworks;

    // Meteorological seasons: winter Dec-Feb, autumn Sep-Nov.
    if (m == 12 || m == 1 || m == 2) return snow;
    if (m == 9 || m == 10 || m == 11) return leaves;

    // Spring and summer get nothing rather than a stand-in.
    return none;
  }

  /// Why the current effect is showing, for the read-only line under the
  /// switch. The viewer should never have to guess what "automatic" decided
  /// (TIVO §4: every guess shows its reason, in place).
  static String reasonFor(DateTime date) {
    final m = date.month;
    final d = date.day;
    if ((m == 12 && d == 31) || (m == 1 && d == 1)) return 'New Year';
    if (m == 7 && d == 4) return 'Independence Day';
    if (m == 12 || m == 1 || m == 2) return 'winter';
    if (m == 9 || m == 10 || m == 11) return 'autumn';
    return m >= 3 && m <= 5 ? 'spring' : 'summer';
  }
}
