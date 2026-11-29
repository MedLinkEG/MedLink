import 'package:flutter/material.dart';
import 'package:medlink/core/theme/app_colors.dart';
import 'package:medlink/features/home/domain/offer.dart';
import 'package:medlink/features/home/presentation/widgets/offer_card.dart';

const _listPadding = 4.0;

class OffersSection extends StatelessWidget {
  const OffersSection({
    required this.title,
    required this.offers,
    super.key,
    this.onViewAll,
    this.onOfferTap,
  });

  final String title;
  final List<Offer> offers;
  final VoidCallback? onViewAll;
  final ValueChanged<Offer>? onOfferTap;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final cardWidth = (screenWidth * 0.38).clamp(140.0, 200.0);
    final textScale = MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 1.5);
    final listHeight = OfferCard.heightFor(textScale) + _listPadding * 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeader(title: title, onViewAll: onViewAll),
        SizedBox(
          height: listHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: _listPadding,
            ),
            itemCount: offers.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final offer = offers[index];
              return OfferCard(
                offer: offer,
                width: cardWidth,
                onTap: () => onOfferTap?.call(offer),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.onViewAll});

  final String title;
  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          TextButton(
            onPressed: onViewAll,
            // Set explicitly so the app theme's button sizing does not
            // stretch it inside the row.
            style: TextButton.styleFrom(
              foregroundColor: AppColors.navy,
              minimumSize: const Size(48, 44),
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            child: const Text(
              'View all',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
