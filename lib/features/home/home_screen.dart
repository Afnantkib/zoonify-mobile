
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:zoonify/features/home/widgets/category_grid.dart';
import 'package:zoonify/features/home/providers/business_provider.dart';
import 'package:zoonify/widgets/business_card.dart';
import 'package:zoonify/utils/app_colors.dart';
import 'package:zoonify/utils/app_styles.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final businesses = ref.watch(allBusinessesProvider);
    final nearbyBusinesses = [...businesses]
      ..sort((a, b) => a.distanceKm.compareTo(b.distanceKm));

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: AppColors.white,
            pinned: true,
            floating: true,
            expandedHeight: 250.0,
            flexibleSpace: FlexibleSpaceBar(
              background: _buildHeader(context),
            ),
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(70.0),
              child: _buildSearchBar(context),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppStyles.spacingLg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Explore by Category', style: AppStyles.h4),
                  const SizedBox(height: AppStyles.spacingMd),
                  const CategoryGrid(),
                  const SizedBox(height: AppStyles.spacingXl),
                  const Text('Nearby & Popular', style: AppStyles.h4),
                  const SizedBox(height: AppStyles.spacingMd),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppStyles.spacingLg, 0, AppStyles.spacingLg, AppStyles.spacingMd
                  ),
                  child: BusinessCard(business: nearbyBusinesses[index]),
                );
              },
              childCount: nearbyBusinesses.length,
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: AppStyles.spacing2Xl),
          )
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.violet50, AppColors.blue50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.violet100, 
                    AppColors.transparent
                  ],
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  stops: [0.0, 0.7],
                ),
              ), 
            ),
          ),
          Padding(
            padding: EdgeInsets.all(AppStyles.spacingXl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Find & Book',
                  style: AppStyles.h2,
                ),
                 Text(
                  'Your Next Appointment',
                  style: AppStyles.display,
                ),
                SizedBox(height: AppStyles.spacingSm),
                Text(
                  'Discover top-rated salons and spas near you.',
                  style: AppStyles.bodyLg,
                ),
              ],
            ),
          ), 
        ],
      ),
    );
  }

  Widget _buildSearchBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacingLg, vertical: AppStyles.spacingMd),
      child: GestureDetector(
        onTap: () => context.push('/search'),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppStyles.spacingMd, 
            vertical: 14
          ),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppStyles.radiusMd),
            boxShadow: AppStyles.shadowMd,
          ),
          child: Row(
            children: [
              const Icon(Icons.search, color: AppColors.gray500),
              const SizedBox(width: AppStyles.spacingSm),
              Text(
                'Search for services, stylists, and more...',
                style: AppStyles.body.copyWith(color: AppColors.gray500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
