import 'package:flutter/material.dart';

import '../../models/crop.dart';

class CropDetailScreen extends StatelessWidget {
  const CropDetailScreen({super.key, required this.crop});

  final Crop crop;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8F1),
      appBar: AppBar(
        title: Text(crop.name),
        centerTitle: true,
        backgroundColor: const Color(0xFFF4F8F1),
        foregroundColor: const Color(0xFF1F3323),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          _CropHeroCard(crop: crop),
          const SizedBox(height: 18),
          CropInfoSection(
            title: 'মৌসুম',
            icon: Icons.calendar_month_rounded,
            content: crop.season,
          ),
          CropInfoSection(
            title: 'মাটি',
            icon: Icons.landscape_rounded,
            content: crop.soil,
          ),
          CropInfoSection(
            title: 'চাষ পদ্ধতি',
            icon: Icons.agriculture_rounded,
            content: crop.cultivationSteps,
          ),
          CropInfoSection(
            title: 'সার ব্যবস্থাপনা',
            icon: Icons.compost_rounded,
            content: crop.fertilizerGuide,
          ),
          CropInfoSection(
            title: 'সেচ ব্যবস্থাপনা',
            icon: Icons.water_drop_rounded,
            content: crop.irrigationGuide,
          ),
          CropInfoSection(
            title: 'রোগ-বালাই',
            icon: Icons.bug_report_rounded,
            content: crop.diseaseGuide,
          ),
          CropInfoSection(
            title: 'ফসল সংগ্রহ',
            icon: Icons.inventory_2_rounded,
            content: crop.harvestingGuide,
          ),
        ],
      ),
    );
  }
}

class _CropHeroCard extends StatelessWidget {
  const _CropHeroCard({required this.crop});

  final Crop crop;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            crop.color,
            const Color(0xFF1F8A45),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: crop.color.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withValues(alpha: 0.24)),
            ),
            child: Icon(crop.icon, color: Colors.white, size: 44),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  crop.name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  crop.shortDescription,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        height: 1.35,
                      ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    crop.category,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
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

class CropInfoSection extends StatelessWidget {
  const CropInfoSection({
    super.key,
    required this.title,
    required this.icon,
    required this.content,
  });

  final String title;
  final IconData icon;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2EBDD)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFE5F4E8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFF1F8A45), size: 23),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF1F3323),
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  content,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF5D6B59),
                        height: 1.45,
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
