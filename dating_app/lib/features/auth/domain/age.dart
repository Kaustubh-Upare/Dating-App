/// Returns true when [birthDate] is at least 18 years before [now],
/// accounting for month and day rather than only the year difference.
bool isAtLeast18(DateTime birthDate, DateTime now) {
  var age = now.year - birthDate.year;
  final hadBirthdayThisYear =
      now.month > birthDate.month ||
      (now.month == birthDate.month && now.day >= birthDate.day);
  if (!hadBirthdayThisYear) {
    age--;
  }
  return age >= 18;
}
