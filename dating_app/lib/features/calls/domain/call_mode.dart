/// The two ways to reach someone from the Calls section.
enum CallMode {
  video,
  audio;

  String get label => switch (this) {
    CallMode.video => 'Video',
    CallMode.audio => 'Audio',
  };

  String get actionLabel => switch (this) {
    CallMode.video => 'Video call',
    CallMode.audio => 'Audio call',
  };
}
