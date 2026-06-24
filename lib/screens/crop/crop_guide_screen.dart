import 'package:flutter/material.dart';

import '../../models/crop.dart';
import 'crop_detail_screen.dart';

class CropGuideScreen extends StatefulWidget {
  const CropGuideScreen({super.key});

  @override
  State<CropGuideScreen> createState() => _CropGuideScreenState();
}

class _CropGuideScreenState extends State<CropGuideScreen> {
  static const List<String> _categories = [
    'সব',
    'ধান',
    'শাকসবজি',
    'ফল',
    'মসলা',
    'ডাল',
  ];

  String _selectedCategory = 'সব';
  String _searchQuery = '';

  List<Crop> get _filteredCrops {
    return cropGuideData.where((crop) {
      final matchesCategory =
          _selectedCategory == 'সব' || crop.category == _selectedCategory;
      final matchesSearch = crop.name.contains(_searchQuery.trim());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _openCropDetail(Crop crop) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CropDetailScreen(crop: crop),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredCrops = _filteredCrops;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F1),
      appBar: AppBar(
        title: const Text('ফসল গাইড'),
        centerTitle: true,
        backgroundColor: const Color(0xFFF4F8F1),
        foregroundColor: const Color(0xFF1F3323),
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'ফসল খুঁজুন...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: const BorderSide(color: Color(0xFFE2EBDD)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: const BorderSide(color: Color(0xFFE2EBDD)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide: const BorderSide(
                          color: Color(0xFF1F8A45),
                          width: 1.4,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _categories.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
                      itemBuilder: (context, index) {
                        final category = _categories[index];
                        final selected = category == _selectedCategory;
                        return FilterChip(
                          label: Text(category),
                          selected: selected,
                          onSelected: (_) {
                            setState(() {
                              _selectedCategory = category;
                            });
                          },
                          showCheckmark: false,
                          backgroundColor: Colors.white,
                          selectedColor: const Color(0xFFE1F2E3),
                          side: BorderSide(
                            color: selected
                                ? const Color(0xFF1F8A45)
                                : const Color(0xFFE2EBDD),
                          ),
                          labelStyle: TextStyle(
                            color: selected
                                ? const Color(0xFF1F8A45)
                                : const Color(0xFF5D6B59),
                            fontWeight:
                                selected ? FontWeight.w800 : FontWeight.w600,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 18),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            sliver: SliverLayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.crossAxisExtent;
                final columns = width >= 760 ? 3 : width >= 520 ? 2 : 1;

                if (filteredCrops.isEmpty) {
                  return const SliverToBoxAdapter(
                    child: _EmptyCropState(),
                  );
                }

                return SliverGrid(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    mainAxisExtent: 214,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final crop = filteredCrops[index];
                      return CropCard(
                        crop: crop,
                        onTap: () => _openCropDetail(crop),
                      );
                    },
                    childCount: filteredCrops.length,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class CropCard extends StatelessWidget {
  const CropCard({
    super.key,
    required this.crop,
    required this.onTap,
  });

  final Crop crop;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE2EBDD)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: crop.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Icon(crop.icon, color: crop.color, size: 30),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          crop.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: const Color(0xFF1F3323),
                                    fontWeight: FontWeight.w800,
                                  ),
                        ),
                        Text(
                          crop.season,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: const Color(0xFF6D7C69),
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Text(
                  crop.shortDescription,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF5D6B59),
                        height: 1.35,
                      ),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: FilledButton.tonalIcon(
                  onPressed: onTap,
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: const Text('বিস্তারিত দেখুন'),
                  style: FilledButton.styleFrom(
                    foregroundColor: const Color(0xFF1F8A45),
                    backgroundColor: const Color(0xFFE5F4E8),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCropState extends StatelessWidget {
  const _EmptyCropState();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2EBDD)),
      ),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFFE5F4E8),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(
              Icons.search_off_rounded,
              color: Color(0xFF1F8A45),
              size: 32,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'কোনো ফসল পাওয়া যায়নি',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: const Color(0xFF1F3323),
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            'অন্য নাম বা বিভাগ দিয়ে আবার চেষ্টা করুন।',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF6D7C69),
                ),
          ),
        ],
      ),
    );
  }
}
