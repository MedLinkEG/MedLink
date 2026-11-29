class Offer {
  const Offer({
    required this.id,
    required this.title,
    required this.providerName,
    required this.distanceKm,
    required this.price,
    this.imageUrl,
    this.discountPercent,
    this.isUsed = false,
  });

  final String id;
  final String title;
  final String providerName;
  final double distanceKm;

  final double price;

  final String? imageUrl;

  final int? discountPercent;
  final bool isUsed;
}
