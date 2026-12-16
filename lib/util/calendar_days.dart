/// Whole calendar days from [from]'s date to [to]'s date, read as dates in
/// the zone each was given in, never as hours between local midnights.
///
/// Review 2026-11-11 (over the cap): `Duration.inDays` between two local
/// midnights truncates the 23-hour day of the spring clock change, so the
/// Monday after it (2027-03-14 in the US) said "Today" a second time, and
/// "Yesterday", "Tomorrow" and the weekday names were a day out all that
/// week. Two UTC dates are always a whole number of 24 hours apart.
int calendarDaysBetween(DateTime from, DateTime to) =>
    DateTime.utc(to.year, to.month, to.day)
        .difference(DateTime.utc(from.year, from.month, from.day))
        .inDays;
