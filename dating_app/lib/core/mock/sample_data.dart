/// TEMPORARY sample data for the Phase 1 shell.
///
/// Nothing here talks to a backend. Every screen that renders this data shows
/// a "Sample data" badge, and interactions only display a notice, so the mock
/// content cannot be mistaken for working features. Replace with repositories
/// and real models when the backend phases land.
library;

class SampleProfile {
  const SampleProfile({
    required this.name,
    required this.age,
    required this.distanceLabel,
    required this.bio,
    required this.interests,
  });

  final String name;
  final int age;
  final String distanceLabel;
  final String bio;
  final List<String> interests;
}

class SampleMatch {
  const SampleMatch({
    required this.name,
    required this.age,
    required this.matchedLabel,
    this.isOnline = false,
  });

  final String name;
  final int age;
  final String matchedLabel;
  final bool isOnline;
}

class SampleConversation {
  const SampleConversation({
    required this.name,
    required this.lastMessage,
    required this.timeLabel,
    this.unreadCount = 0,
    this.isOnline = false,
  });

  final String name;
  final String lastMessage;
  final String timeLabel;
  final int unreadCount;
  final bool isOnline;
}

const sampleProfiles = <SampleProfile>[
  SampleProfile(
    name: 'Ananya',
    age: 27,
    distanceLabel: '2 km away',
    bio:
        'Weekend hiker, filter-coffee enthusiast, and always planning the '
        'next trip.',
    interests: ['Hiking', 'Coffee', 'Photography'],
  ),
  SampleProfile(
    name: 'Meera',
    age: 25,
    distanceLabel: '4 km away',
    bio: 'Bookshop browser and amateur baker. Ask me about my sourdough.',
    interests: ['Books', 'Baking', 'Live music'],
  ),
  SampleProfile(
    name: 'Kabir',
    age: 31,
    distanceLabel: '7 km away',
    bio:
        'Runs at sunrise, cooks at night. Looking for someone to split a '
        'plate with.',
    interests: ['Running', 'Cooking', 'Travel'],
  ),
];

const sampleMatches = <SampleMatch>[
  SampleMatch(
    name: 'Ananya',
    age: 27,
    matchedLabel: 'Matched 2 days ago',
    isOnline: true,
  ),
  SampleMatch(name: 'Meera', age: 25, matchedLabel: 'Matched last week'),
  SampleMatch(name: 'Kabir', age: 31, matchedLabel: 'Matched 3 weeks ago'),
];

const sampleConversations = <SampleConversation>[
  SampleConversation(
    name: 'Ananya',
    lastMessage: 'That sounds like a plan 😊',
    timeLabel: '2m',
    unreadCount: 2,
    isOnline: true,
  ),
  SampleConversation(
    name: 'Meera',
    lastMessage: 'Hey! How was your weekend?',
    timeLabel: '1h',
  ),
  SampleConversation(
    name: 'Rohan',
    lastMessage: 'Sent a photo',
    timeLabel: 'Yesterday',
    unreadCount: 1,
  ),
  SampleConversation(
    name: 'Kabir',
    lastMessage: 'See you there!',
    timeLabel: 'Mon',
  ),
];

const sampleOwnProfile = SampleProfile(
  name: 'Aarav',
  age: 28,
  distanceLabel: 'Bengaluru',
  bio:
      'Product designer who likes long walks, short playlists, and trying '
      'new food.',
  interests: ['Design', 'Music', 'Food'],
);
