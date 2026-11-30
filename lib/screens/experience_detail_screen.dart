import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  final Experience experience;

  const ExperienceDetailScreen({super.key, required this.experience});

  @override
  Widget build(BuildContext context) {
    final startDate = experience.startedAt ?? '-';
    final endDate = experience.isOngoing
        ? 'Present'
        : experience.endedAt ?? '-';

    return Scaffold(
      appBar: AppBar(title: const Text('Experience Detail')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thumbnail
            if (experience.thumbnail != null &&
                experience.thumbnail!.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  experience.thumbnail!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      width: double.infinity,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.broken_image, size: 48),
                    );
                  },
                ),
              ),

            const SizedBox(height: 20),

            // Position / Role
            Text(
              experience.title,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Organization
            Text(
              experience.organization,
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 20),

            // Period
            _buildInfoSection(
              context,
              title: 'Period',
              content: '$startDate - $endDate',
            ),

            const SizedBox(height: 16),

            // Description
            _buildInfoSection(
              context,
              title: 'Description',
              content: experience.description.isEmpty
                  ? '-'
                  : experience.description,
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoSection(
    BuildContext context, {
    required String title,
    required String content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleSmall
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        Text(content, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
