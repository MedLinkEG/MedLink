import 'package:medlink/features/home/domain/offer.dart';

const mockPharmacyOffers = [
  Offer(
    id: 'p1',
    title: 'Vitamin C 1000 mg',
    providerName: 'Pharmacy A',
    distanceKm: 0.8,
    price: 120,
    discountPercent: 15,
  ),
  Offer(
    id: 'p2',
    title: 'Glucose test strips',
    providerName: 'Pharmacy B',
    distanceKm: 1.6,
    price: 85.5,
  ),
  Offer(
    id: 'p3',
    title: 'Digital thermometer',
    providerName: 'Pharmacy C',
    distanceKm: 2.1,
    price: 95,
    discountPercent: 20,
  ),
];
