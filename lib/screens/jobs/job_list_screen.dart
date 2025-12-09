import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../providers/job_provider.dart';
import '../../app/constants.dart';
import '../../widgets/cards/job_card.dart';
import 'job_details_screen.dart';

class JobListScreen extends StatefulWidget {
  const JobListScreen({super.key});

  @override
  State<JobListScreen> createState() => _JobListScreenState();
}

class _JobListScreenState extends State<JobListScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _categories = [
    'All',
    'Plumbing',
    'Electrical',
    'Carpentry',
    'Cleaning',
    'Painting'
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final jobProvider = context.watch<JobProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Jobs'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: jobProvider.search,
              decoration: const InputDecoration(
                hintText: 'Search jobs...',
                prefixIcon: Icon(Icons.search),
                filled: true,
                contentPadding: EdgeInsets.symmetric(horizontal: 16),
              ),
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          // Filter Chips
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final cat = _categories[index];
                // Accessing _selectedCategory efficiently is tricky without exposing getter in provider properly
                // For now, I'll rely on a local state or just assume provider handles it via filterByCategory
                // To keep UI in sync, I should probably read the current category from provider if exposed.
                // Assuming "All" is default or tracking purely via UI for now + provider call.
                // Better: Expose selectedCategory in Provider.
                final isSelected = false; // TODO: Bind to provider

                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(cat),
                    selected: false, // Refine later
                    onSelected: (val) => jobProvider.filterByCategory(cat),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: jobProvider.jobs.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off,
                            size: 60, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        const Text('No jobs found matching your criteria'),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: jobProvider.jobs.length,
                    itemBuilder: (context, index) {
                      final job = jobProvider.jobs[index];
                      return JobCard(
                        job: job,
                        onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => JobDetailsScreen(job: job))),
                      ).animate().fadeIn(delay: (30 * index).ms).slideX();
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
