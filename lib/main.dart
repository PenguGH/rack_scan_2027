import 'package:flutter/material.dart';

void main() {
  runApp(const StyleMuseApp());
}

const ink = Color(0xFF20231F);
const mutedInk = Color(0xFF74776F);
const canvas = Color(0xFFF7F6F2);
const accent = Color(0xFF6B7657);
const line = Color(0xFFE9E7E0);

class StyleMuseApp extends StatelessWidget {
  const StyleMuseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Style Muse',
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

  @override
  void initState() {
    super.initState();
    _generatedRecommendation = StyleRecommendation.forInputs('Brunch', 'Mild', 'Classic');
  }

  void _generateRecommendation() {
    setState(() {
      _generatedOccasion = _occasion;
      _generatedRecommendation = StyleRecommendation.forInputs(_occasion, _weather, _style);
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
              padding: const EdgeInsets.fromLTRB(22, 12, 22, 32),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _buildHeader(),
                  const SizedBox(height: 25),
                  _buildWeatherCard(),
                  const SizedBox(height: 27),
                  _buildSectionTitle('What’s on your calendar?', 'OCCASION'),
                  const SizedBox(height: 13),
                  _buildOccasions(),
                  const SizedBox(height: 24),
                  _buildSectionTitle('Your style, your rules', 'PERSONAL STYLE'),
                  const SizedBox(height: 13),
                  _buildStyles(),
                  const SizedBox(height: 22),
                  _buildGenerateButton(),
                  const SizedBox(height: 30),
                  _buildRecommendation(),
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
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFE9EBDD),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(Icons.auto_awesome, color: accent, size: 21),
        ),
        const SizedBox(width: 11),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'STYLE MUSE',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.8,
              ),
            ),
            SizedBox(height: 2),
            Text('Your personal style edit', style: TextStyle(color: mutedInk, fontSize: 12)),
          ],
        ),
        const Spacer(),
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: line),
          ),
          child: const Icon(Icons.person_outline_rounded, color: ink, size: 21),
        ),
      ],
    );
  }

  Widget _buildWeatherCard() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFF26342C),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(_weatherIcon(_weather), color: const Color(0xFFE9D9A6), size: 26),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'WEATHER CHECK',
                  style: TextStyle(
                    color: Color(0xFFBCC5B9),
                    fontSize: 10,
                    letterSpacing: 1.35,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_weatherLabel(_weather)} · outfit-ready',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            initialValue: _weather,
            tooltip: 'Change weather',
            color: Colors.white,
            onSelected: (value) => setState(() {
              _weather = value;
              _isSaved = false;
            }),
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'Mild', child: Text('Mild · 20°C')),
              PopupMenuItem(value: 'Sunny', child: Text('Sunny · 28°C')),
              PopupMenuItem(value: 'Cold', child: Text('Cold · 9°C')),
              PopupMenuItem(value: 'Rainy', child: Text('Rainy · 15°C')),
            ],
            child: const Padding(
              padding: EdgeInsets.all(7),
              child: Icon(Icons.tune_rounded, color: Colors.white, size: 19),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title, String eyebrow) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(
            color: accent,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          title,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, letterSpacing: -0.4),
        ),
      ],
    );
  }

  Widget _buildOccasions() {
    const occasions = [
      ('Brunch', Icons.local_cafe_outlined),
      ('Work', Icons.work_outline_rounded),
      ('Date night', Icons.favorite_border_rounded),
      ('Event', Icons.celebration_outlined),
    ];
    return Wrap(
      spacing: 8,
      runSpacing: 9,
      children: occasions.map((entry) {
        final selected = _occasion == entry.$1;
        return ChoiceChip(
          avatar: Icon(entry.$2, size: 16, color: selected ? Colors.white : mutedInk),
          label: Text(entry.$1),
          selected: selected,
          showCheckmark: false,
          onSelected: (_) => setState(() {
            _occasion = entry.$1;
            _isSaved = false;
          }),
          labelStyle: TextStyle(
            color: selected ? Colors.white : ink,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          backgroundColor: Colors.white,
          selectedColor: ink,
          side: BorderSide(color: selected ? ink : line),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 8),
        );
      }).toList(),
    );
  }

  Widget _buildStyles() {
    const styles = ['Classic', 'Minimal', 'Romantic', 'Bold'];
    return Wrap(
      spacing: 8,
      children: styles.map((style) {
        final selected = _style == style;
        return ChoiceChip(
          label: Text(style),
          selected: selected,
          showCheckmark: false,
          onSelected: (_) => setState(() {
            _style = style;
            _isSaved = false;
          }),
          labelStyle: TextStyle(
            color: selected ? accent : mutedInk,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
          backgroundColor: Colors.transparent,
          selectedColor: const Color(0xFFE9EBDD),
          side: BorderSide(color: selected ? const Color(0xFFE9EBDD) : line),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        );
      }).toList(),
    );
  }

  Widget _buildGenerateButton() {
    return SizedBox(
      height: 53,
      child: FilledButton(
        onPressed: _generateRecommendation,
        style: FilledButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.auto_awesome, size: 18),
            SizedBox(width: 9),
            Text(
              'Create my look',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendation() {
    final recommendation = _generatedRecommendation;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'THE DAILY EDIT',
                    style: TextStyle(
                      color: accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Made for your ${_generatedOccasion.toLowerCase()}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: _isSaved ? 'Saved' : 'Save look',
              onPressed: () => setState(() => _isSaved = !_isSaved),
              icon: Icon(
                _isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                color: _isSaved ? accent : mutedInk,
              ),
            ),
          ],
        ),
        const SizedBox(height: 7),
        Text(
          recommendation.note,
          style: const TextStyle(color: mutedInk, fontSize: 13, height: 1.45),
        ),
        const SizedBox(height: 15),
        _RecommendationTile(
          icon: Icons.checkroom_rounded,
          label: 'THE OUTFIT',
          title: recommendation.outfit,
          detail: recommendation.outfitDetail,
          color: const Color(0xFFE9EBDD),
        ),
        const SizedBox(height: 9),
        _RecommendationTile(
          icon: Icons.auto_awesome,
          label: 'THE FINISHING TOUCHES',
          title: recommendation.accessories,
          detail: recommendation.accessoriesDetail,
          color: const Color(0xFFF1E8DD),
        ),
        const SizedBox(height: 9),
        _RecommendationTile(
          icon: Icons.spa_outlined,
          label: 'THE SCENT',
          title: recommendation.fragrance,
          detail: recommendation.fragranceDetail,
          color: const Color(0xFFE8ECE9),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.lightbulb_outline_rounded, color: accent, size: 17),
            const SizedBox(width: 7),
            Expanded(
              child: Text(
                recommendation.tip,
                style: const TextStyle(color: mutedInk, fontSize: 12, height: 1.4),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return NavigationBar(
      height: 66,
      backgroundColor: canvas,
      indicatorColor: const Color(0xFFE9EBDD),
      selectedIndex: 0,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.auto_awesome_outlined),
          selectedIcon: Icon(Icons.auto_awesome),
          label: 'Discover',
        ),
        NavigationDestination(icon: Icon(Icons.checkroom_outlined), label: 'Wardrobe'),
        NavigationDestination(icon: Icon(Icons.bookmark_border_rounded), label: 'Saved'),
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
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14)),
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
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(detail, style: const TextStyle(color: mutedInk, fontSize: 11, height: 1.35)),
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

  factory StyleRecommendation.forInputs(String occasion, String weather, String style) {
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
      ['Linen co-ord & a fine-knit layer', 'Soft tailoring & a crisp shirt', 'Slip dress & a cropped jacket', 'Sculptural midi & a sleek blazer'],
      ['Cotton poplin & relaxed trousers', 'A clean-cut blazer & straight-leg pants', 'A fluid blouse & tailored pants', 'A strong-shoulder jacket & wide-leg pants'],
      ['A silky blouse & tailored jeans', 'A little black dress, reimagined', 'A draped dress in a soft tone', 'A statement top & sleek trousers'],
      ['A polished matching set', 'A sharp suit with a simple base', 'A romantic flowing dress', 'A bold, architectural silhouette'],
    ];
    const accessories = [
      ['Gold hoops, a woven tote & leather slides', 'A slim watch, structured tote & loafers', 'Delicate hoops, a shoulder bag & low heels', 'Sculptural earrings, a clutch & strappy heels'],
      ['A small leather crossbody & simple studs', 'A structured tote & a classic watch', 'A delicate pendant & a soft leather bag', 'A graphic belt & one standout accessory'],
      ['A woven bag & fine gold layers', 'A clean clutch & understated earrings', 'Pearl drops & a delicate chain', 'A bold cuff & a compact statement bag'],
      ['A tonal bag & polished everyday jewelry', 'A sleek belt & timeless leather accessories', 'A subtle hair detail & fine jewelry', 'Oversized earrings & a confident accent'],
    ];
    const fragrances = [
      ['Soft citrus with a clean musk', 'Fresh bergamot with green tea', 'Peony, pear & sheer musk', 'Bright neroli with warm woods'],
      ['Citrus woods with an airy finish', 'Iris and soft cedar', 'White florals with a clean musk', 'Green spice with dry woods'],
      ['A sheer floral with a hint of vanilla', 'Skin musk with a touch of amber', 'Rosewater and soft sandalwood', 'Amber floral with a modern edge'],
      ['Fresh fig and cedar', 'Subtle vetiver and clean musk', 'Jasmine with a soft skin scent', 'Smoky woods with warm spice'],
    ];
    final weatherNote = switch (weather) {
      'Sunny' => 'Keep fabrics breathable and let the accessories do the talking.',
      'Cold' => 'Layer a warm outer piece over the look and finish with closed-toe shoes.',
      'Rainy' => 'Choose a water-resistant layer and shoes with a practical sole.',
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
      fragranceDetail: weather == 'Sunny' ? 'A light application for warmer weather' : 'A balanced, easy-to-wear scent',
      note: 'A considered look for your ${occasion.toLowerCase()}, shaped around ${style.toLowerCase()} style and today’s weather.',
      tip: '$weatherNote $colorMood',
    );
  }
}
