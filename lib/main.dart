import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const AniConApp());
}

class AniConApp extends StatelessWidget {
  const AniConApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF0F172A);
    final baseScheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    );

    return MaterialApp(
      title: 'AniCon · Condex',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: baseScheme.copyWith(
          primary: const Color(0xFF1B4BFF),
          secondary: const Color(0xFFFFC857),
          tertiary: const Color(0xFF00A88B),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8FC),
        textTheme: GoogleFonts.spaceGroteskTextTheme(),
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
        ),
      ),
      home: const AniConHomePage(),
    );
  }
}

class Convention {
  const Convention({
    required this.name,
    required this.city,
    required this.region,
    required this.dates,
    required this.venue,
    required this.description,
    required this.tags,
    required this.headliners,
    required this.highlight,
    required this.attendance,
    required this.hotelNightsFrom,
  });

  final String name;
  final String city;
  final String region;
  final String dates;
  final String venue;
  final String description;
  final List<String> tags;
  final List<String> headliners;
  final String highlight;
  final int attendance;
  final int hotelNightsFrom;
}

class ScheduleItem {
  ScheduleItem({
    required this.title,
    required this.time,
    required this.location,
    this.remind = true,
  });

  final String title;
  final String time;
  final String location;
  bool remind;
}

class CosplayPlan {
  const CosplayPlan({
    required this.name,
    required this.character,
    required this.due,
    required this.tasks,
  });

  final String name;
  final String character;
  final String due;
  final List<String> tasks;
}

class FriendPin {
  const FriendPin({
    required this.name,
    required this.zone,
    required this.status,
    required this.dx,
    required this.dy,
  });

  final String name;
  final String zone;
  final String status;
  final double dx;
  final double dy;
}

class HotelOption {
  const HotelOption({
    required this.name,
    required this.distance,
    required this.price,
    required this.perks,
  });

  final String name;
  final String distance;
  final String price;
  final List<String> perks;
}

class AniConHomePage extends StatefulWidget {
  const AniConHomePage({super.key});

  @override
  State<AniConHomePage> createState() => _AniConHomePageState();
}

class _AniConHomePageState extends State<AniConHomePage> {
  final List<Convention> conventions = [
    const Convention(
      name: 'Anime Expo',
      city: 'Los Angeles, CA',
      region: 'West',
      dates: 'Jul 4-7, 2026',
      venue: 'LA Convention Center',
      description: 'Massive industry reveals, concert nights, and endless artist alley rows.',
      tags: ['Concerts', 'Industry', 'Artist Alley', 'Maps'],
      headliners: ['Yuki Kajiura', 'Trigger Studio', 'Yoh Yoshinari'],
      highlight: 'Night Market + City Hall deck takeover',
      attendance: 115000,
      hotelNightsFrom: 189,
    ),
    const Convention(
      name: 'Anime NYC',
      city: 'New York, NY',
      region: 'East',
      dates: 'Nov 15-17, 2026',
      venue: 'Javits Center',
      description: 'Premieres, autograph halls, and Hudson-side cosplay shoots.',
      tags: ['Premieres', 'Guests', 'Expo', 'Photos'],
      headliners: ['CloverWorks', 'Sally Amaki'],
      highlight: 'Pier 84 cosplay crawl + skyline meetups',
      attendance: 62000,
      hotelNightsFrom: 209,
    ),
    const Convention(
      name: 'Sakura-Con',
      city: 'Seattle, WA',
      region: 'West',
      dates: 'Mar 28-30, 2026',
      venue: 'Seattle Convention Center',
      description: 'Old-school AMVs meet modern premieres and chill tea lounges.',
      tags: ['AMVs', 'Tea Lounge', 'Guests', 'Maps'],
      headliners: ['KOTOKO', 'Science SARU'],
      highlight: 'Late-night DJ set in Summit tower',
      attendance: 33000,
      hotelNightsFrom: 179,
    ),
    const Convention(
      name: 'Otakon',
      city: 'Washington, DC',
      region: 'East',
      dates: 'Aug 2-4, 2026',
      venue: 'Walter E. Washington Convention Center',
      description: 'Pan-Asian culture, martial arts hall, and charity auctions.',
      tags: ['Culture', 'Workshops', 'Guests'],
      headliners: ['RADWIMPS', 'Production I.G'],
      highlight: 'Outdoor matsuri with pop-up food alleys',
      attendance: 40000,
      hotelNightsFrom: 165,
    ),
    const Convention(
      name: 'Anime Central',
      city: 'Chicago, IL',
      region: 'Central',
      dates: 'May 15-17, 2026',
      venue: 'Donald E. Stephens Convention Center',
      description: 'Midwest flagship with rave blocks and late-night arcade halls.',
      tags: ['Arcade', 'Raves', 'Panels'],
      headliners: ['Flow', 'Studio Orange'],
      highlight: 'Friday midnight rave + foam glow walk',
      attendance: 34000,
      hotelNightsFrom: 149,
    ),
  ];

  final List<ScheduleItem> schedule = [
    ScheduleItem(title: 'Chainsaw Man panel', time: 'Fri · 11:00 AM', location: 'Room 204'),
    ScheduleItem(title: 'Cosplay meetup: JJK', time: 'Fri · 3:30 PM', location: 'Skybridge B'),
    ScheduleItem(title: 'Concert: AniNight Live', time: 'Sat · 8:00 PM', location: 'Main Hall'),
    ScheduleItem(title: 'Artist Alley sprint', time: 'Sun · 10:00 AM', location: 'Hall D'),
  ];

  final List<CosplayPlan> cosplans = const [
    CosplayPlan(
      name: 'Blade of the Immortal',
      character: 'Manji',
      due: 'Debut Sat',
      tasks: ['Seal wrap weathering', 'Katana scabbard paint', 'Pack prosthetic scars'],
    ),
    CosplayPlan(
      name: 'Honkai: Star Rail',
      character: 'Kafka',
      due: 'Debut Fri',
      tasks: ['Wig steam + curl', 'Boot covers fit check', 'Ribbon LEDs test'],
    ),
  ];

  final List<FriendPin> friends = const [
    FriendPin(name: 'Alex', zone: 'Exhibit Aisle 300', status: 'At a signing', dx: 0.22, dy: 0.28),
    FriendPin(name: 'Mina', zone: 'Food court', status: 'Grabbing onigiri', dx: 0.62, dy: 0.64),
    FriendPin(name: 'Jay', zone: 'Artist Alley', status: 'Row K', dx: 0.78, dy: 0.34),
  ];

  final List<HotelOption> hotels = const [
    HotelOption(
      name: 'Hotel Indigo Downtown',
      distance: '0.2 mi walk',
      price: '\$189/night',
      perks: ['Late checkout for Sunday', 'Shuttle to artist alley entrance'],
    ),
    HotelOption(
      name: 'Skyline Marriott',
      distance: '0.5 mi walk',
      price: '\$159/night',
      perks: ['Free breakfast', 'Early bag drop'],
    ),
    HotelOption(
      name: 'Harbor Suites',
      distance: '0.8 mi rail',
      price: '\$132/night',
      perks: ['Partnered badge pickup desk', 'Quiet floor request'],
    ),
  ];

  final List<String> regions = ['All', 'West', 'Central', 'East'];
  String search = '';
  String region = 'All';

  @override
  Widget build(BuildContext context) {
    final filtered = conventions.where((c) {
      final matchesQuery = c.name.toLowerCase().contains(search) ||
          c.city.toLowerCase().contains(search) ||
          c.tags.any((t) => t.toLowerCase().contains(search));
      final matchesRegion = region == 'All' || c.region == region;
      return matchesQuery && matchesRegion;
    }).toList();

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth > 900;
            return Stack(
              children: [
                Positioned.fill(
                  child: IgnorePointer(
                    ignoring: true,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFEEF2FF), Color(0xFFF7F8FC)],
                        ),
                      ),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(context, wide),
                      const SizedBox(height: 20),
                      _buildSearchFilters(context, wide),
                      const SizedBox(height: 16),
                      _buildConventionSection(context, filtered, wide),
                      const SizedBox(height: 22),
                      _buildPlannerSection(context, wide),
                      const SizedBox(height: 22),
                      _buildCosplaySection(context, wide),
                      const SizedBox(height: 22),
                      _buildFriendsSection(context),
                      const SizedBox(height: 22),
                      _buildHotelSection(context, wide),
                      const SizedBox(height: 26),
                      _buildFooter(context),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool wide) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'AniCon by Condex',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'All-in-one anime convention OS — browse every North American con, build schedules, plan cosplays, and meet friends only during show hours.',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.grey.shade800,
                            height: 1.3,
                          ),
                    ),
                  ],
                ),
              ),
              if (wide)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: scheme.secondary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text('Browse is free', style: TextStyle(fontWeight: FontWeight.w700)),
                      SizedBox(height: 4),
                      Text('Sign in only to save schedules, cosplans, or friends', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.map_outlined),
                label: const Text('Browse conventions'),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.calendar_today),
                label: const Text('Build my weekend'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  side: BorderSide(color: scheme.primary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  foregroundColor: scheme.primary,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.handshake_outlined),
                label: const Text('Friend hours only'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  side: BorderSide(color: scheme.tertiary),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  foregroundColor: scheme.tertiary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 18,
            runSpacing: 10,
            children: [
              _StatChip(label: 'Conventions indexed', value: '380+'),
              _StatChip(label: 'North America coverage', value: '100%'),
              _StatChip(label: 'Friend visibility', value: 'Con hours only'),
              _StatChip(label: 'Cosplay templates', value: '50+ patterns'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchFilters(BuildContext context, bool wide) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Find your next con', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                Text('No account needed to browse', style: TextStyle(color: Colors.grey.shade600)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  flex: wide ? 3 : 1,
                  child: TextField(
                    decoration: const InputDecoration(
                      hintText: 'Search by city, con, or tag (e.g., concerts, maps)',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (value) => setState(() => search = value.toLowerCase()),
                  ),
                ),
                if (wide) const SizedBox(width: 12),
                if (wide)
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: regions
                          .map(
                            (r) => Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: ChoiceChip(
                                label: Text(r),
                                selected: region == r,
                                onSelected: (_) => setState(() => region = r),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
              ],
            ),
            if (!wide) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                children: regions
                    .map(
                      (r) => ChoiceChip(
                        label: Text(r),
                        selected: region == r,
                        onSelected: (_) => setState(() => region = r),
                      ),
                    )
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildConventionSection(BuildContext context, List<Convention> filtered, bool wide) {
    final gridCount = wide ? 3 : 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Conventions across North America', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              Text('Maps, guests, schedules, activities', style: TextStyle(color: Colors.grey.shade700)),
            ],
          ),
        ),
        GridView.builder(
          itemCount: filtered.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: gridCount,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: wide ? 1.6 : 1.1,
          ),
          itemBuilder: (context, index) {
            final con = filtered[index];
            return _ConventionCard(con: con);
          },
        ),
      ],
    );
  }

  Widget _buildPlannerSection(BuildContext context, bool wide) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: wide ? 2 : 1,
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Your weekend builder', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                      Text('Reminders sync to device', style: TextStyle(color: Colors.grey.shade700)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ...schedule.map((item) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                                const SizedBox(height: 4),
                                Text('${item.time} · ${item.location}', style: TextStyle(color: Colors.grey.shade700)),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Text('Remind', style: TextStyle(color: Colors.grey.shade700)),
                              Switch(
                                value: item.remind,
                                onChanged: (value) => setState(() => item.remind = value),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 10),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_alarm),
                    label: const Text('Add panel, meetup, or photoshoot'),
                  ),
                ],
              ),
            ),
          ),
        ),
        if (wide) const SizedBox(width: 14),
        Expanded(
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 0,
            color: scheme.tertiary.withOpacity(0.07),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pre-con checklist', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  const _CheckRow(text: 'Link badge + QR to wallet'),
                  const _CheckRow(text: 'Download convention maps offline'),
                  const _CheckRow(text: 'Set quiet hours for friend pings'),
                  const _CheckRow(text: 'Pack repair kit + chargers'),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_active_outlined),
                    label: const Text('Enable con-hours notifications'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCosplaySection(BuildContext context, bool wide) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Cosplay planning templates', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                Text('Auto-reminders before debut', style: TextStyle(color: Colors.grey.shade700)),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: cosplans.map((plan) => _CosplayCard(plan: plan, wide: wide)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFriendsSection(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Friend visibility (con hours only)', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                Text('You control when sharing is on', style: TextStyle(color: Colors.grey.shade700)),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              height: 230,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [scheme.primary.withOpacity(0.08), scheme.tertiary.withOpacity(0.08)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    left: 18,
                    top: 18,
                    child: Row(
                      children: const [
                        Icon(Icons.shield_outlined, size: 18),
                        SizedBox(width: 6),
                        Text('Sharing auto-disables after closing hours'),
                      ],
                    ),
                  ),
                  ...friends.map((friend) => Positioned(
                        left: friend.dx * 320,
                        top: friend.dy * 220,
                        child: _FriendPin(friend: friend),
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHotelSection(BuildContext context, bool wide) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Hotels around each venue', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                Text('Filters: shuttles, price, late checkout', style: TextStyle(color: Colors.grey.shade700)),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: hotels.map((hotel) => _HotelCard(hotel: hotel, wide: wide)).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [scheme.primary.withOpacity(0.12), scheme.secondary.withOpacity(0.12)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Condex streamlines your entire weekend', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text('Browse free. Sign in only if you want to save schedules, cosplay plans, or enable friend visibility during convention hours.'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 12,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text('Start exploring'),
              ),
              OutlinedButton(
                onPressed: () {},
                child: const Text('See sample weekend'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(value, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(color: Colors.grey.shade700)),
        ],
      ),
    );
  }
}

class _ConventionCard extends StatelessWidget {
  const _ConventionCard({required this.con});
  final Convention con;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(con.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                      Text(con.city, style: TextStyle(color: Colors.grey.shade700)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: scheme.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(con.region, style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('${con.dates} · ${con.venue}', style: TextStyle(color: Colors.grey.shade800, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(con.description, style: TextStyle(color: Colors.grey.shade700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: con.tags
                  .map(
                    (tag) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Text(tag),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.people_outline, size: 18, color: Colors.grey.shade700),
                const SizedBox(width: 6),
                Text('${con.attendance ~/ 1000}k expected'),
                const SizedBox(width: 12),
                Icon(Icons.hotel_class_outlined, size: 18, color: Colors.grey.shade700),
                const SizedBox(width: 6),
                Text('Hotels from ${con.hotelNightsFrom}/night'),
              ],
            ),
            const SizedBox(height: 8),
            Text('Headliners: ${con.headliners.join(', ')}', style: const TextStyle(fontWeight: FontWeight.w700)),
            Text('Do not miss: ${con.highlight}', style: TextStyle(color: scheme.secondary, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Row(
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.schedule),
                  label: const Text('View schedule'),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.map_outlined),
                  label: const Text('Maps & guests'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CosplayCard extends StatelessWidget {
  const _CosplayCard({required this.plan, required this.wide});
  final CosplayPlan plan;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final width = wide ? 280.0 : double.infinity;
    return Container(
      width: width,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(plan.name, style: const TextStyle(fontWeight: FontWeight.w800)),
          Text(plan.character, style: TextStyle(color: Colors.grey.shade700)),
          const SizedBox(height: 6),
          Text(plan.due, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ...plan.tasks.map((t) => Row(
                children: [
                  const Icon(Icons.check_circle, size: 16, color: Colors.green),
                  const SizedBox(width: 6),
                  Expanded(child: Text(t)),
                ],
              )),
        ],
      ),
    );
  }
}

class _FriendPin extends StatelessWidget {
  const _FriendPin({required this.friend});
  final FriendPin friend;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(friend.name, style: const TextStyle(fontWeight: FontWeight.w800)),
              Text(friend.zone, style: TextStyle(color: Colors.grey.shade700)),
              Text(friend.status, style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: scheme.primary, shape: BoxShape.circle),
        ),
      ],
    );
  }
}

class _HotelCard extends StatelessWidget {
  const _HotelCard({required this.hotel, required this.wide});
  final HotelOption hotel;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final width = wide ? 240.0 : double.infinity;
    return Container(
      width: width,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(hotel.name, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(hotel.distance, style: TextStyle(color: Colors.grey.shade700)),
          Text(hotel.price, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          ...hotel.perks.map((perk) => Row(
                children: [
                  const Icon(Icons.check, size: 16, color: Colors.green),
                  const SizedBox(width: 6),
                  Expanded(child: Text(perk)),
                ],
              )),
        ],
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, size: 18, color: Colors.green),
          const SizedBox(width: 6),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
