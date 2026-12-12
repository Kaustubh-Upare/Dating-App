/// A person available for a paid one-on-one video call.
///
/// Temporary model for the Live section. Real availability and pricing will
/// come from the backend once the calls and payments phases land.
class CallProfile {
  const CallProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.distanceLabel,
    required this.bio,
    required this.interests,
    required this.languages,
    required this.occupation,
    required this.ratePerMinute,
    this.isOnline = false,
  });

  final String id;
  final String name;
  final int age;
  final String city;
  final String distanceLabel;
  final String bio;
  final List<String> interests;
  final List<String> languages;
  final String occupation;

  /// Price in rupees for each minute of a call.
  final int ratePerMinute;
  final bool isOnline;

  String get firstName => name.split(' ').first;

  /// Display price, e.g. `₹15/min`.
  String get rateLabel => '₹$ratePerMinute/min';
}
