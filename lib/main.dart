import 'package:flutter/material.dart';

void main() {
  runApp(const StyleMuseApp());
}

const ink = Color(0xFF17201B);
const mutedInk = Color(0xFF788079);
const canvas = Color(0xFFF4F3EE);
const accent = Color(0xFF566B5B);
const line = Color(0xFFE3E5DE);
const cream = Color(0xFFF8F0DE);

class StyleMuseApp extends StatelessWidget {
  const StyleMuseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VibeCheck',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          surface: canvas,
          onSurface: ink,
        ),
        fontFamily: 'Roboto',
      ),
      home: const StyleHomePage(),
    );
  }
}

class StyleHomePage extends StatefulWidget {
  const StyleHomePage({super.key});

  @override
  State<StyleHomePage> createState() => _StyleHomePageState();
}

class _StyleHomePageState extends State<StyleHomePage> {
  String _occasion = 'Brunch';
  String _weather = 'Mild';
  String _style = 'Classic';
  bool _isSaved = false;
  String _generatedOccasion = 'Brunch';
  late StyleRecommendation _generatedRecommendation;
  int _selectedNav = 0;

  @override
  void initState() {
    super.initState();
    _generatedRecommendation =
        StyleRecommendation.forInputs('Brunch', 'Mild', 'Classic');
  }

  void _generateRecommendation() {
    setState(() {
      _generatedOccasion = _occasion;
      _generatedRecommendation =
          StyleRecommendation.forInputs(_occasion, _weather, _style);
      _isSaved = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildHeader(),
                  const SizedBox(height: 26),
                  _buildDaySummary(),
                  const SizedBox(height: 18),
                  _buildSchedule(),
                  const SizedBox(height: 26),
                  _buildDailyLook(),
                  const SizedBox(height: 18),
                  _buildLookDetails(),
                  const SizedBox(height: 22),
                  _buildContextControls(),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: ink,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(Icons.checkroom_rounded,
              color: Colors.white, size: 22),
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('VibeCheck',
                  style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5)),
              SizedBox(height: 2),
              Text('Your day, thoughtfully styled',
                  style: TextStyle(color: mutedInk, fontSize: 12)),
            ],
          ),
        ),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            border: Border.all(color: line),
          ),
          child: const Icon(Icons.person_outline_rounded, color: ink, size: 21),
        ),
      ],
    );
  }

  Widget _buildDaySummary() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF26372D), Color(0xFF536657)],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(
              color: Color(0x1A17201B), blurRadius: 18, offset: Offset(0, 8))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('WEDNESDAY · DEC 30',
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.65),
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.4)),
                    const SizedBox(height: 7),
                    const Text('Good morning, Alex',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.8)),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.11),
                    borderRadius: BorderRadius.circular(14)),
                child: Row(
                  children: [
                    Icon(_weatherIcon(_weather),
                        color: const Color(0xFFF2DDA4), size: 20),
                    const SizedBox(width: 7),
                    Text(
                        _weather == 'Rainy'
                            ? '58°'
                            : _weather == 'Cold'
                                ? '43°'
                                : _weather == 'Sunny'
                                    ? '82°'
                                    : '68°',
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            _weather == 'Rainy'
                ? 'Rain through lunch. We’ll keep you polished, warm, and dry.'
                : 'A mild day with two stops. Here’s the one look that works for both.',
            style: TextStyle(
                color: Colors.white.withOpacity(0.82),
                fontSize: 13,
                height: 1.45),
          ),
        ],
      ),
    );
  }

  Widget _buildSchedule() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SCHEDULE',
            style: TextStyle(
              color: accent,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _buildScheduleItem('Meeting with John', '10:00 AM', '11:00 AM',
              Icons.person_outline),
          _buildScheduleItem('Project presentation', '1:00 PM', '2:00 PM',
              Icons.pie_chart_outline),
          _buildScheduleItem('Dinner with family', '7:00 PM', '8:30 PM',
              Icons.restaurant_menu),
        ],
      ),
    );
  }

  Widget _buildScheduleItem(
      String title, String startTime, String endTime, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: accent, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(startTime,
                        style: TextStyle(color: mutedInk, fontSize: 13)),
                    const SizedBox(width: 8),
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                          color: mutedInk, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 8),
                    Text(endTime,
                        style: TextStyle(color: mutedInk, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyLook() {
    final recommendation = _generatedRecommendation;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'YOUR DAILY LOOK',
            style: TextStyle(
              color: accent,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'For your ${_generatedOccasion.toLowerCase()}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: const Color(0xFFE9EBDD),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.checkroom_rounded, color: accent, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      recommendation.outfit,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      recommendation.outfitDetail,
                      style:
                          TextStyle(color: mutedInk, fontSize: 13, height: 1.4),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: _isSaved ? 'Saved' : 'Save look',
                onPressed: () => setState(() => _isSaved = !_isSaved),
                icon: Icon(
                  _isSaved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: _isSaved ? accent : mutedInk,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLookDetails() {
    final recommendation = _generatedRecommendation;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'LOOK DETAILS',
            style: TextStyle(
              color: accent,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          _RecommendationTile(
            icon: Icons.checkroom_rounded,
            label: 'THE OUTFIT',
            title: recommendation.outfit,
            detail: recommendation.outfitDetail,
            color: const Color(0xFFE9EBDD),
          ),
          const SizedBox(height: 12),
          _RecommendationTile(
            icon: Icons.auto_awesome,
            label: 'THE FINISHING TOUCHES',
            title: recommendation.accessories,
            detail: recommendation.accessoriesDetail,
            color: const Color(0xFFF1E8DD),
          ),
          const SizedBox(height: 12),
          _RecommendationTile(
            icon: Icons.spa_outlined,
            label: 'THE SCENT',
            title: recommendation.fragrance,
            detail: recommendation.fragranceDetail,
            color: const Color(0xFFE8ECE9),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.lightbulb_outline_rounded,
                  color: accent, size: 17),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  recommendation.tip,
                  style: const TextStyle(
                      color: mutedInk, fontSize: 12, height: 1.4),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildContextControls() {
    return Row(
      children: [
        Expanded(
          child: FilledButton(
            onPressed: _generateRecommendation,
            style: FilledButton.styleFrom(
              backgroundColor: accent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            child: const Text(
              'Refresh look',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            foregroundColor: accent,
            side: BorderSide(color: accent),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: const Text(
            'View in wardrobe',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return NavigationBar(
      height: 68,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: const Color(0xFFE8EDE6),
      selectedIndex: _selectedNav,
      onDestinationSelected: (index) => setState(() => _selectedNav = index),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.today_outlined),
          selectedIcon: Icon(Icons.today_rounded),
          label: 'Today',
        ),
        NavigationDestination(
          icon: Icon(Icons.checkroom_outlined),
          selectedIcon: Icon(Icons.checkroom_rounded),
          label: 'Wardrobe',
        ),
        NavigationDestination(
          icon: Icon(Icons.bookmark_border_rounded),
          selectedIcon: Icon(Icons.bookmark_rounded),
          label: 'Saved',
        ),
      ],
    );
  }

  IconData _weatherIcon(String weather) => switch (weather) {
        'Sunny' => Icons.wb_sunny_outlined,
        'Cold' => Icons.ac_unit_rounded,
        'Rainy' => Icons.water_drop_outlined,
        _ => Icons.wb_cloudy_outlined,
      };

  String _weatherLabel(String weather) => switch (weather) {
        'Sunny' => 'Sunny · 28°C',
        'Cold' => 'Cold · 9°C',
        'Rainy' => 'Rainy · 15°C',
        _ => 'Mild · 20°C',
      };
}

class _RecommendationTile extends StatelessWidget {
  const _RecommendationTile({
    required this.icon,
    required this.label,
    required this.title,
    required this.detail,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String title;
  final String detail;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: line),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
                color: color, borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, size: 21, color: accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: mutedInk,
                    fontSize: 9,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 4),
                Text(title,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(detail,
                    style: const TextStyle(
                        color: mutedInk, fontSize: 11, height: 1.35)),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFFB7B9B2)),
        ],
      ),
    );
  }
}

class StyleRecommendation {
  const StyleRecommendation({
    required this.outfit,
    required this.outfitDetail,
    required this.accessories,
    required this.accessoriesDetail,
    required this.fragrance,
    required this.fragranceDetail,
    required this.note,
    required this.tip,
  });

  final String outfit;
  final String outfitDetail;
  final String accessories;
  final String accessoriesDetail;
  final String fragrance;
  final String fragranceDetail;
  final String note;
  final String tip;

  factory StyleRecommendation.forInputs(
      String occasion, String weather, String style) {
    final occasionIndex = switch (occasion) {
      'Work' => 1,
      'Date night' => 2,
      'Event' => 3,
      _ => 0,
    };
    final styleIndex = switch (style) {
      'Minimal' => 1,
      'Romantic' => 2,
      'Bold' => 3,
      _ => 0,
    };

    const outfits = [
      [
        'Linen co-ord & a fine-knit layer',
        'Soft tailoring & a crisp shirt',
        'Slip dress & a cropped jacket',
        'Sculptural midi & a sleek blazer'
      ],
      [
        'Cotton poplin & relaxed trousers',
        'A clean-cut blazer & straight-leg pants',
        'A fluid blouse & tailored pants',
        'A strong-shoulder jacket & wide-leg pants'
      ],
      [
        'A silky blouse & tailored jeans',
        'A little black dress, reimagined',
        'A draped dress in a soft tone',
        'A statement top & sleek trousers'
      ],
      [
        'A polished matching set',
        'A sharp suit with a simple base',
        'A romantic flowing dress',
        'A bold, architectural silhouette'
      ],
    ];
    const accessories = [
      [
        'Gold hoops, a woven tote & leather slides',
        'A slim watch, structured tote & loafers',
        'Delicate hoops, a shoulder bag & low heels',
        'Sculptural earrings, a clutch & strappy heels'
      ],
      [
        'A small leather crossbody & simple studs',
        'A structured tote & a classic watch',
        'A delicate pendant & a soft leather bag',
        'A graphic belt & one standout accessory'
      ],
      [
        'A woven bag & fine gold layers',
        'A clean clutch & understated earrings',
        'Pearl drops & a delicate chain',
        'A bold cuff & a compact statement bag'
      ],
      [
        'A tonal bag & polished everyday jewelry',
        'A sleek belt & timeless leather accessories',
        'A subtle hair detail & fine jewelry',
        'Oversized earrings & a confident accent'
      ],
    ];
    const fragrances = [
      [
        'Soft citrus with a clean musk',
        'Fresh bergamot with green tea',
        'Peony, pear & sheer musk',
        'Bright neroli with warm woods'
      ],
      [
        'Citrus woods with an airy finish',
        'Iris and soft cedar',
        'White florals with a clean musk',
        'Green spice with dry woods'
      ],
      [
        'A sheer floral with a hint of vanilla',
        'Skin musk with a touch of amber',
        'Rosewater and soft sandalwood',
        'Amber floral with a modern edge'
      ],
      [
        'Fresh fig and cedar',
        'Subtle vetiver and clean musk',
        'Jasmine with a soft skin scent',
        'Smoky woods with warm spice'
      ],
    ];
    final weatherNote = switch (weather) {
      'Sunny' =>
        'Keep fabrics breathable and let the accessories do the talking.',
      'Cold' =>
        'Layer a warm outer piece over the look and finish with closed-toe shoes.',
      'Rainy' =>
        'Choose a water-resistant layer and shoes with a practical sole.',
      _ => 'A light layer keeps the look comfortable from day into evening.',
    };
    final colorMood = switch (style) {
      'Minimal' => 'Keep the palette tonal and the lines clean.',
      'Romantic' => 'Soft textures and delicate details make it feel personal.',
      'Bold' => 'Anchor one statement piece with a quieter base.',
      _ => 'A timeless base lets the thoughtful details shine.',
    };
    final outfit = outfits[occasionIndex][styleIndex];
    final outfitDetail = weather == 'Cold'
        ? 'Add a wool coat · $style edit'
        : weather == 'Rainy'
            ? 'Layer with a light water-resistant trench'
            : '$style edit · suited to ${occasion.toLowerCase()}';

    return StyleRecommendation(
      outfit: outfit,
      outfitDetail: outfitDetail,
      accessories: accessories[occasionIndex][styleIndex],
      accessoriesDetail: weather == 'Rainy'
          ? 'Choose weather-friendly finishes today'
          : 'Easy details, considered finish',
      fragrance: fragrances[occasionIndex][styleIndex],
      fragranceDetail: weather == 'Sunny'
          ? 'A light application for warmer weather'
          : 'A balanced, easy-to-wear scent',
      note:
          'A considered look for your ${occasion.toLowerCase()}, shaped around ${style.toLowerCase()} style and today’s weather.',
      tip: '$weatherNote $colorMood',
    );
  }
}
