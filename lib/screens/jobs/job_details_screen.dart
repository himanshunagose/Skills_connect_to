import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../models/job_model.dart';
import '../../app/constants.dart';

class JobDetailsScreen extends StatelessWidget {
  final JobPostModel job;

  const JobDetailsScreen({super.key, required this.job});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 200,
            leading: const BackButton(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.primary,
                child: Center(
                  child: Icon(Icons.work_outline,
                      size: 80, color: Colors.white.withOpacity(0.3)),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(label: Text(job.category)),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat.yMMMd().format(job.postedAt),
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    job.title,
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    NumberFormat.currency(symbol: AppConstants.currencySymbol)
                        .format(job.budget),
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: AppColors.accent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Text('Description',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(job.description, style: theme.textTheme.bodyMedium),

                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),

                  Text('Bids (${job.bids.length})',
                      style: theme.textTheme.titleLarge),
                  const SizedBox(height: 16),

                  if (job.bids.isEmpty)
                    const Text('No bids yet. Be the first!')
                  else
                    ...job.bids.map((bid) => ListTile(
                          leading: CircleAvatar(
                              backgroundImage: NetworkImage(bid.workerImage)),
                          title: Text(bid.workerName),
                          subtitle: Text(bid.proposal),
                          trailing: Text(
                            NumberFormat.currency(symbol: '\$')
                                .format(bid.amount),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        )),

                  const SizedBox(height: 80), // Fab space
                ],
              ).animate().fadeIn().slideY(begin: 0.1),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          boxShadow: [
            BoxShadow(
                color: Colors.black12,
                blurRadius: 10,
                offset: const Offset(0, -5))
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            // Show Bid Bottom Sheet
          },
          child: const Text('Place a Bid'),
        ),
      ),
    );
  }
}
