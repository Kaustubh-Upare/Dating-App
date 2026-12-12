import 'package:dating_app/features/calls/domain/call_profile.dart';

/// TEMPORARY sample people for the Calls section.
///
/// Nothing here talks to a backend and no call or payment is ever started. The
/// screen shows a "Sample data" badge and every call action only displays a
/// notice, so mock content cannot be mistaken for a working feature.
const sampleCallProfiles = <CallProfile>[
  CallProfile(
    id: 'ananya',
    name: 'Ananya',
    age: 27,
    city: 'Bengaluru',
    distanceKm: 2,
    bio:
        'Weekend hiker, filter-coffee enthusiast, and always planning the '
        'next trip. Tell me the last place that surprised you.',
    interests: ['Hiking', 'Coffee', 'Photography'],
    languages: ['English', 'Hindi', 'Kannada'],
    occupation: 'Product designer',
    ratePerMinute: 15,
    isOnline: true,
    isFeatured: true,
  ),
  CallProfile(
    id: 'meera',
    name: 'Meera',
    age: 25,
    city: 'Bengaluru',
    distanceKm: 4,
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
    distanceKm: 7,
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
    distanceKm: 11,
    bio:
        'Music producer with a soft spot for old records. I will happily '
        'send you a playlist before we even say hello.',
    interests: ['Guitars', 'Records', 'Stand-up'],
    languages: ['English', 'Hindi'],
    occupation: 'Music producer',
    ratePerMinute: 25,
    isOnline: true,
    isFeatured: true,
  ),
  CallProfile(
    id: 'isha',
    name: 'Isha',
    age: 24,
    city: 'Bengaluru',
    distanceKm: 5,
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
    distanceKm: 3,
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
    distanceKm: 9,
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
    distanceKm: 6,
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
    distanceKm: 4,
    bio:
        'Illustrator drawing strangers on the metro. My camera roll is '
        'ninety percent clouds.',
    interests: ['Art', 'Coffee', 'Indie music'],
    languages: ['English', 'Kannada'],
    occupation: 'Illustrator',
    ratePerMinute: 10,
    isOnline: true,
    isFeatured: true,
  ),
  CallProfile(
    id: 'arjun',
    name: 'Arjun',
    age: 32,
    city: 'Bengaluru',
    distanceKm: 13,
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
    distanceKm: 8,
    bio:
        'Dancer and part-time food critic. I will make you try the thing on '
        'the menu you always skip.',
    interests: ['Dance', 'Fitness', 'Food'],
    languages: ['English', 'Hindi'],
    occupation: 'Dancer',
    ratePerMinute: 19,
    isOnline: true,
    isFeatured: true,
  ),
  CallProfile(
    id: 'vikram',
    name: 'Vikram',
    age: 34,
    city: 'Bengaluru',
    distanceKm: 10,
    bio:
        'Photographer who spends too long waiting for the light. Trekking '
        'on long weekends, filter coffee every morning.',
    interests: ['Cameras', 'Trekking', 'Coffee'],
    languages: ['English', 'Hindi', 'Kannada'],
    occupation: 'Photographer',
    ratePerMinute: 24,
  ),
  CallProfile(
    id: 'aisha',
    name: 'Aisha',
    age: 28,
    city: 'Bengaluru',
    distanceKm: 3,
    bio:
        'Architect who notices the door handles in every building. Ask me '
        'about my favourite staircase in the city.',
    interests: ['Architecture', 'Ceramics', 'Walking'],
    languages: ['English', 'Hindi'],
    occupation: 'Architect',
    ratePerMinute: 17,
    isOnline: true,
  ),
  CallProfile(
    id: 'nikhil',
    name: 'Nikhil',
    age: 27,
    city: 'Bengaluru',
    distanceKm: 2,
    bio:
        'Game designer who explains rules badly and wins anyway. Board games '
        'on Fridays, badminton on Sundays.',
    interests: ['Board games', 'Badminton', 'Anime'],
    languages: ['English', 'Hindi', 'Tamil'],
    occupation: 'Game designer',
    ratePerMinute: 13,
  ),
  CallProfile(
    id: 'pooja',
    name: 'Pooja',
    age: 29,
    city: 'Bengaluru',
    distanceKm: 7,
    bio:
        'Doctor by day, terrible singer by night. I will absolutely ask you '
        'what you ate today.',
    interests: ['Cooking', 'Singing', 'Badminton'],
    languages: ['English', 'Hindi', 'Marathi'],
    occupation: 'Doctor',
    ratePerMinute: 26,
    isOnline: true,
    isFeatured: true,
  ),
  CallProfile(
    id: 'sameer',
    name: 'Sameer',
    age: 33,
    city: 'Bengaluru',
    distanceKm: 12,
    bio:
        'Lawyer who argues for a living and listens for fun. I make a mean '
        'omelette at midnight.',
    interests: ['Reading', 'Cooking', 'Theatre'],
    languages: ['English', 'Hindi', 'Urdu'],
    occupation: 'Lawyer',
    ratePerMinute: 28,
  ),
  CallProfile(
    id: 'riya',
    name: 'Riya',
    age: 24,
    city: 'Bengaluru',
    distanceKm: 14,
    bio:
        'Content creator who spends more time editing than filming. My dog '
        'steals every video I make.',
    interests: ['Filmmaking', 'Dogs', 'Thrifting'],
    languages: ['English', 'Hindi'],
    occupation: 'Content creator',
    ratePerMinute: 11,
    isOnline: true,
  ),
  CallProfile(
    id: 'karan',
    name: 'Karan',
    age: 30,
    city: 'Bengaluru',
    distanceKm: 9,
    bio:
        'Chef who cooks for strangers on weekends. Tell me the one dish you '
        'could eat forever.',
    interests: ['Cooking', 'Football', 'Travel'],
    languages: ['English', 'Hindi', 'Punjabi'],
    occupation: 'Chef',
    ratePerMinute: 21,
  ),
  CallProfile(
    id: 'divya',
    name: 'Divya',
    age: 25,
    city: 'Bengaluru',
    distanceKm: 8,
    bio:
        'Data scientist who secretly loves spreadsheets and openly loves '
        'cats. Bad at small talk, excellent at playlists.',
    interests: ['Cats', 'Music', 'Puzzles'],
    languages: ['English', 'Hindi', 'Kannada'],
    occupation: 'Data scientist',
    ratePerMinute: 15,
    isOnline: true,
  ),
  CallProfile(
    id: 'farhan',
    name: 'Farhan',
    age: 31,
    city: 'Bengaluru',
    distanceKm: 6,
    bio:
        'Filmmaker who quotes movies badly. I know a café with no signal '
        'and the best filter coffee in town.',
    interests: ['Cinema', 'Coffee', 'Cycling'],
    languages: ['English', 'Hindi'],
    occupation: 'Filmmaker',
    ratePerMinute: 23,
  ),
  CallProfile(
    id: 'anjali',
    name: 'Anjali',
    age: 27,
    city: 'Bengaluru',
    distanceKm: 5,
    bio:
        'Teacher who reads three books at once. I will beat you at trivia '
        'and then help you study.',
    interests: ['Books', 'Trivia', 'Gardening'],
    languages: ['English', 'Hindi', 'Kannada'],
    occupation: 'Teacher',
    ratePerMinute: 9,
    isOnline: true,
  ),
  CallProfile(
    id: 'manish',
    name: 'Manish',
    age: 35,
    city: 'Bengaluru',
    distanceKm: 4,
    bio:
        'Entrepreneur who has strong opinions about dosa. Weekends are for '
        'long drives and longer conversations.',
    interests: ['Startups', 'Drives', 'Food'],
    languages: ['English', 'Hindi', 'Kannada'],
    occupation: 'Entrepreneur',
    ratePerMinute: 32,
    isFeatured: true,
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
