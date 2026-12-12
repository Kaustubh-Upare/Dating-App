import 'package:dating_app/features/live_calls/domain/call_profile.dart';

/// TEMPORARY sample people for the Live section.
///
/// Nothing here talks to a backend and no call or payment is ever started. The
/// screen shows a "Sample data" badge and the call button only displays a
/// notice, so mock content cannot be mistaken for a working feature.
const sampleCallProfiles = <CallProfile>[
  CallProfile(
    id: 'ananya',
    name: 'Ananya',
    age: 27,
    city: 'Bengaluru',
    distanceLabel: '2 km away',
    bio:
        'Weekend hiker, filter-coffee enthusiast, and always planning the '
        'next trip. Tell me the last place that surprised you.',
    interests: ['Hiking', 'Coffee', 'Photography'],
    languages: ['English', 'Hindi', 'Kannada'],
    occupation: 'Product designer',
    ratePerMinute: 15,
    isOnline: true,
  ),
  CallProfile(
    id: 'meera',
    name: 'Meera',
    age: 25,
    city: 'Bengaluru',
    distanceLabel: '4 km away',
    bio:
        'Bookshop browser and amateur baker. Ask me about my sourdough and '
        'I will talk for an hour.',
    interests: ['Books', 'Baking', 'Live music'],
    languages: ['English', 'Hindi'],
    occupation: 'Pastry chef',
    ratePerMinute: 18,
    isOnline: true,
  ),
  CallProfile(
    id: 'kabir',
    name: 'Kabir',
    age: 31,
    city: 'Bengaluru',
    distanceLabel: '7 km away',
    bio:
        'Runs at sunrise, cooks at night. Looking for someone to split a '
        'plate with and argue about the best chai in town.',
    interests: ['Running', 'Cooking', 'Travel'],
    languages: ['English', 'Hindi', 'Marathi'],
    occupation: 'Product manager',
    ratePerMinute: 20,
  ),
  CallProfile(
    id: 'rohan',
    name: 'Rohan',
    age: 29,
    city: 'Bengaluru',
    distanceLabel: '11 km away',
    bio:
        'Music producer with a soft spot for old records. I will happily '
        'send you a playlist before we even say hello.',
    interests: ['Guitars', 'Records', 'Stand-up'],
    languages: ['English', 'Hindi'],
    occupation: 'Music producer',
    ratePerMinute: 25,
    isOnline: true,
  ),
  CallProfile(
    id: 'isha',
    name: 'Isha',
    age: 24,
    city: 'Bengaluru',
    distanceLabel: '5 km away',
    bio:
        'Architecture student who sketches cafés instead of studying in '
        'them. Currently obsessed with indie films.',
    interests: ['Sketching', 'Cats', 'Indie films'],
    languages: ['English', 'Kannada'],
    occupation: 'Architecture student',
    ratePerMinute: 12,
    isOnline: true,
  ),
  CallProfile(
    id: 'aditya',
    name: 'Aditya',
    age: 30,
    city: 'Bengaluru',
    distanceLabel: '3 km away',
    bio:
        'Chef by trade, cyclist by weekend. I know every good street-food '
        'corner within ten kilometres.',
    interests: ['Street food', 'Cycling', 'Jazz'],
    languages: ['English', 'Hindi'],
    occupation: 'Chef',
    ratePerMinute: 22,
  ),
  CallProfile(
    id: 'sana',
    name: 'Sana',
    age: 26,
    city: 'Bengaluru',
    distanceLabel: '9 km away',
    bio:
        'UX researcher who asks too many questions, in the best way. Yoga '
        'in the morning, podcasts on every commute.',
    interests: ['Yoga', 'Podcasts', 'Travel'],
    languages: ['English', 'Hindi', 'Urdu'],
    occupation: 'UX researcher',
    ratePerMinute: 16,
    isOnline: true,
  ),
  CallProfile(
    id: 'dev',
    name: 'Dev',
    age: 28,
    city: 'Bengaluru',
    distanceLabel: '6 km away',
    bio:
        'Data analyst who reads sci-fi on the bus and plays chess on '
        'weeknights. Bad at small talk, good at big talk.',
    interests: ['Cricket', 'Chess', 'Sci-fi'],
    languages: ['English', 'Hindi'],
    occupation: 'Data analyst',
    ratePerMinute: 14,
  ),
  CallProfile(
    id: 'nisha',
    name: 'Nisha',
    age: 23,
    city: 'Bengaluru',
    distanceLabel: '4 km away',
    bio:
        'Illustrator drawing strangers on the metro. My camera roll is '
        'ninety percent clouds.',
    interests: ['Art', 'Coffee', 'Indie music'],
    languages: ['English', 'Kannada'],
    occupation: 'Illustrator',
    ratePerMinute: 10,
    isOnline: true,
  ),
  CallProfile(
    id: 'arjun',
    name: 'Arjun',
    age: 32,
    city: 'Bengaluru',
    distanceLabel: '13 km away',
    bio:
        'Building a company and trying to stay human while doing it. Tennis '
        'on Sundays, wine on Fridays.',
    interests: ['Startups', 'Tennis', 'Wine'],
    languages: ['English', 'Hindi'],
    occupation: 'Founder',
    ratePerMinute: 30,
  ),
  CallProfile(
    id: 'tara',
    name: 'Tara',
    age: 26,
    city: 'Bengaluru',
    distanceLabel: '8 km away',
    bio:
        'Dancer and part-time food critic. I will make you try the thing on '
        'the menu you always skip.',
    interests: ['Dance', 'Fitness', 'Food'],
    languages: ['English', 'Hindi'],
    occupation: 'Dancer',
    ratePerMinute: 19,
    isOnline: true,
  ),
  CallProfile(
    id: 'vikram',
    name: 'Vikram',
    age: 34,
    city: 'Bengaluru',
    distanceLabel: '10 km away',
    bio:
        'Photographer who spends too long waiting for the light. Trekking '
        'on long weekends, filter coffee every morning.',
    interests: ['Cameras', 'Trekking', 'Coffee'],
    languages: ['English', 'Hindi', 'Kannada'],
    occupation: 'Photographer',
    ratePerMinute: 24,
  ),
];

CallProfile? callProfileById(String id) {
  for (final profile in sampleCallProfiles) {
    if (profile.id == id) {
      return profile;
    }
  }
  return null;
}
