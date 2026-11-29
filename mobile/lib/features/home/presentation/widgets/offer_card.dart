import 'package:flutter/material.dart';
import 'package:medlink/core/theme/app_colors.dart';
import 'package:medlink/features/home/domain/offer.dart';

const _cardRadius = BorderRadius.all(Radius.circular(16));
const _imageHeight = 90.0;
const _infoHeight = 100.0;

class OfferCard extends StatelessWidget {
  const OfferCard({
    required this.offer,
    required this.width,
    super.key,
    this.onTap,
  });

  final Offer offer;
  final double width;
  final VoidCallback? onTap;

  static double heightFor(double textScale) =>
      _imageHeight + _infoHeight * textScale;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: _cardRadius,
          boxShadow: [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: _cardRadius,
          child: Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _OfferImage(offer: offer),
                  Expanded(child: _OfferInfo(offer: offer)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OfferImage extends StatelessWidget {
  const _OfferImage({required this.offer});

  final Offer offer;

  @override
  Widget build(BuildContext context) {
    final discount = offer.discountPercent;

    return SizedBox(
      height: _imageHeight,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.tileStart, AppColors.tileEnd],
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: _Photo(url: offer.imageUrl)),
            if (discount != null)
              PositionedDirectional(
                top: 8,
                start: 8,
                child: _Chip(
                  label: '-$discount%',
                  background: AppColors.discountBg,
                  foreground: AppColors.discountText,
                ),
              ),
            if (offer.isUsed)
              const PositionedDirectional(
                bottom: 8,
                start: 8,
                child: _Chip(
                  label: 'Used',
                  background: AppColors.surface,
                  foreground: AppColors.navy,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final photoUrl = url;
    if (photoUrl == null) return const _PhotoPlaceholder();

    return Padding(
      padding: const EdgeInsets.all(8),
      child: Image.network(
        photoUrl,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, progress) =>
            progress == null ? child : const _PhotoPlaceholder(),
        errorBuilder: (_, _, _) => const _PhotoPlaceholder(),
      ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  const _PhotoPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Icon(Icons.medication_outlined, size: 30, color: AppColors.navy),
    );
  }
}

class _OfferInfo extends StatelessWidget {
  const _OfferInfo({required this.offer});

  final Offer offer;

  @override
  Widget build(BuildContext context) {
    final distance = offer.distanceKm.toStringAsFixed(1);

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            offer.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w800,
              height: 1.2,
            ),
          ),
          const Spacer(),
          Text(
            '${offer.providerName} · $distance km',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            _formatPrice(offer.price),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.teal,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({
    required this.label,
    required this.background,
    required this.foreground,
  });

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Text(
          label,
          style: TextStyle(
            color: foreground,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

String _formatPrice(double price) {
  final isWhole = price == price.roundToDouble();
  return 'EGP ${price.toStringAsFixed(isWhole ? 0 : 2)}';
}
