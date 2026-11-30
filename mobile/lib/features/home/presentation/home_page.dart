import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:medlink/core/router/app_routes.dart';
import 'package:medlink/features/home/data/hero_banner_slides.dart';
import 'package:medlink/features/home/data/mock_offers.dart';
import 'package:medlink/features/home/domain/hero_banner_slide.dart';
import 'package:medlink/features/home/domain/home_category.dart';
import 'package:medlink/features/home/presentation/providers/location_providers.dart';
import 'package:medlink/features/home/presentation/widgets/category_shortcuts.dart';
import 'package:medlink/features/home/presentation/widgets/hero_banner.dart';
import 'package:medlink/features/home/presentation/widgets/home_header.dart';
import 'package:medlink/features/home/presentation/widgets/offers_section.dart';
import 'package:medlink/features/notifications/presentation/providers/unread_notifications_provider.dart';
import 'package:medlink/shared/widgets/coming_soon.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedLocation = ref.watch(selectedLocationProvider);
    final locations = ref.watch(savedLocationsProvider);
    final hasUnread = ref.watch(unreadNotificationsCountProvider) > 0;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HomeHeader(
              selectedLocation: selectedLocation,
              locations: locations,
              hasUnreadNotifications: hasUnread,
              onLocationSelected: ref
                  .read(selectedLocationProvider.notifier)
                  .select,
              onMapTap: () => context.push(AppRoutes.map),
              onNotificationsTap: () => context.push(AppRoutes.notifications),
              onSearchTap: () => context.push(AppRoutes.search),
              onScanTap: () => context.go(AppRoutes.ai),
            ),
            const SizedBox(height: 16),
            CategoryShortcuts(
              onTap: (category) => _openCategory(context, category),
            ),
            const SizedBox(height: 16),
            HeroBanner(
              slides: heroBannerSlides,
              onCtaTap: (slide) => _runBannerAction(context, slide.action),
            ),
            const SizedBox(height: 16),
            OffersSection(
              title: 'Pharmacy offers',
              offers: mockPharmacyOffers,
              onViewAll: () => showComingSoon(context, 'Pharmacy offers'),
              onOfferTap: (offer) => showComingSoon(context, offer.title),
            ),
            const SizedBox(height: 16),
            OffersSection(
              title: 'Seller offers',
              offers: mockSellerOffers,
              onViewAll: () => showComingSoon(context, 'Seller offers'),
              onOfferTap: (offer) => showComingSoon(context, offer.title),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Future<void> _openCategory(
    BuildContext context,
    HomeCategory category,
  ) async {
    switch (category) {
      case HomeCategory.prescriptionScan:
        context.go(AppRoutes.ai);
      case HomeCategory.orders:
        await context.push(AppRoutes.orders);
      case HomeCategory.pharmacies:
        showComingSoon(context, 'Pharmacies');
      case HomeCategory.sellerOffers:
        showComingSoon(context, 'Seller offers');
      case HomeCategory.notifyMe:
        showComingSoon(context, 'Notify me');
      case HomeCategory.favorites:
        showComingSoon(context, 'Favorites');
    }
  }

  Future<void> _runBannerAction(
    BuildContext context,
    HeroBannerAction action,
  ) async {
    switch (action) {
      case HeroBannerAction.scanPrescription:
        context.go(AppRoutes.ai);
      case HeroBannerAction.notifyMe:
        showComingSoon(context, 'Notify me');
      case HeroBannerAction.sell:
        await context.push(AppRoutes.sell);
    }
  }
}
