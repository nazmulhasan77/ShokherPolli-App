import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/crop/crop_guide_screen.dart';

void main() {
  runApp(const ShokherPolliApp());
}

class ShokherPolliApp extends StatelessWidget {
  const ShokherPolliApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seedGreen = Color(0xFF1F8A45);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shokher Polli',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedGreen,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F8F1),
        textTheme: GoogleFonts.hindSiliguriTextTheme(),
        useMaterial3: true,
      ),
      home: const ShokherHomePage(),
    );
  }
}

class ShokherHomePage extends StatefulWidget {
  const ShokherHomePage({super.key});

  @override
  State<ShokherHomePage> createState() => _ShokherHomePageState();
}

class _ShokherHomePageState extends State<ShokherHomePage> {
  int _selectedIndex = 0;

  final List<ServiceItem> _services = const [
    ServiceItem('কৃষি গাইড', Icons.eco_rounded, Color(0xFF2E7D32)),
    ServiceItem('খামার গাইড', Icons.agriculture_rounded, Color(0xFFD35400)),
    ServiceItem('মার্কেটপ্লেস', Icons.storefront_rounded, Color(0xFF00897B)),
    ServiceItem('উদ্যোক্তা সহায়তা', Icons.handshake_rounded, Color(0xFF5E35B1)),
    ServiceItem('প্রশিক্ষণ', Icons.school_rounded, Color(0xFF7CB342)),
    ServiceItem('আবহাওয়া', Icons.cloud_rounded, Color(0xFF039BE5)),
  ];

  final List<CropItem> _crops = const [
    CropItem('ধান', '🌾', 'রোপা আমন'),
    CropItem('গম', '🌱', 'শীতকালীন'),
    CropItem('আলু', '🥔', 'উচ্চ ফলন'),
    CropItem('টমেটো', '🍅', 'সবজি ফসল'),
  ];

  void _openService(ServiceItem service) {
    if (service.title == 'কৃষি গাইড') {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => const CropGuideScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
              sliver: SliverList(
                delegate: SliverChildListDelegate.fixed([
                  const HeaderBar(),
                  const SizedBox(height: 18),
                  const HeroSection(),
                  const SizedBox(height: 18),
                  const WeatherCard(),
                  const SizedBox(height: 24),
                  const SectionTitle(title: 'সেবা সমূহ'),
                  const SizedBox(height: 12),
                  ServiceGrid(services: _services, onServiceTap: _openService),
                  const SizedBox(height: 24),
                  const SectionTitle(title: 'জনপ্রিয় ফসল'),
                  const SizedBox(height: 12),
                  CropList(crops: _crops),
                  const SizedBox(height: 24),
                  const FarmingTipCard(),
                ]),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE1F2E3),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'হোম',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book_rounded),
            label: 'গাইড',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_basket_outlined),
            selectedIcon: Icon(Icons.shopping_basket_rounded),
            label: 'মার্কেট',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'প্রোফাইল',
          ),
        ],
      ),
    );
  }
}

class HeaderBar extends StatelessWidget {
  const HeaderBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: const Color(0xFFE5F4E8),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Icon(Icons.spa_rounded, color: Color(0xFF1F8A45)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'শুভ সকাল',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: const Color(0xFF6D7C69),
                    ),
              ),
              Text(
                'শখের পল্লী আপনার পাশে',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: const Color(0xFF1F3323),
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
        IconButton.filledTonal(
          onPressed: () {},
          icon: const Icon(Icons.notifications_none_rounded),
          color: const Color(0xFF1F8A45),
          tooltip: 'নোটিফিকেশন',
        ),
      ],
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1F8A45), Color(0xFF55A630)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1F8A45).withValues(alpha: 0.22),
            blurRadius: 24,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'শখের পল্লী',
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Shokher Polli',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.82),
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
                ),
                child: const Icon(
                  Icons.agriculture_rounded,
                  color: Colors.white,
                  size: 40,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            'শখ থেকে স্বাবলম্বিতা',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'From Passion to Prosperity',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Colors.white.withValues(alpha: 0.78),
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'কৃষি, খামার, বাজার ও উদ্যোক্তা সহায়তা—সব এক অ্যাপে',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.88),
                  height: 1.35,
                ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: () {},
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF1F8A45),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
            ),
            icon: const Icon(Icons.add_circle_outline_rounded),
            label: const Text(
              'পণ্য যোগ করুন',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class WeatherCard extends StatelessWidget {
  const WeatherCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2EBDD)),
      ),
      child: Row(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFFE3F4FA),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.wb_cloudy_rounded,
              color: Color(0xFF039BE5),
              size: 34,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'আজকের আবহাওয়া',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF1F3323),
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 3),
                Text(
                  'ঢাকা • আংশিক মেঘলা',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF6D7C69),
                      ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '২৯°',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: const Color(0xFF1F8A45),
                      fontWeight: FontWeight.w800,
                    ),
              ),
              Text(
                'আর্দ্রতা ৭২%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: const Color(0xFF6D7C69),
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: const Color(0xFF1F3323),
            fontWeight: FontWeight.w800,
          ),
    );
  }
}

class ServiceGrid extends StatelessWidget {
  const ServiceGrid({
    super.key,
    required this.services,
    required this.onServiceTap,
  });

  final List<ServiceItem> services;
  final ValueChanged<ServiceItem> onServiceTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: services.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.92,
      ),
      itemBuilder: (context, index) {
        final service = services[index];
        return Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            onTap: () => onServiceTap(service),
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFFE2EBDD)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: service.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(service.icon, color: service.color, size: 26),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    service.title,
                    maxLines: 2,
                    textAlign: TextAlign.center,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF1F3323),
                          fontWeight: FontWeight.w700,
                          height: 1.15,
                        ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class CropList extends StatelessWidget {
  const CropList({super.key, required this.crops});

  final List<CropItem> crops;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: crops.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final crop = crops[index];
          return Container(
            width: 118,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFE2EBDD)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(crop.emoji, style: const TextStyle(fontSize: 30)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      crop.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: const Color(0xFF1F3323),
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    Text(
                      crop.note,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF6D7C69),
                          ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FarmingTipCard extends StatelessWidget {
  const FarmingTipCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFFFE6A8)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFFFECB3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.lightbulb_rounded,
              color: Color(0xFFF9A825),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'আজকের উদ্যোগ পরামর্শ',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF3F3210),
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'শখের কাজকে নিয়মিত আয়মুখী করতে ছোট লক্ষ্য ঠিক করুন, খরচ লিখে রাখুন এবং বাজারের চাহিদা দেখে পণ্য প্রস্তুত করুন।',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF6B5B26),
                        height: 1.4,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceItem {
  const ServiceItem(this.title, this.icon, this.color);

  final String title;
  final IconData icon;
  final Color color;
}

class CropItem {
  const CropItem(this.name, this.emoji, this.note);

  final String name;
  final String emoji;
  final String note;
}
