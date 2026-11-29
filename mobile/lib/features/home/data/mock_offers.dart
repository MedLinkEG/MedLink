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

const mockSellerOffers = [
  Offer(
    id: 's1',
    title: 'Wheelchair, standard',
    providerName: 'Seller B',
    distanceKm: 2.4,
    price: 1800,
    discountPercent: 12,
    isUsed: true,
  ),
  Offer(
    id: 's2',
    title: 'Nebulizer machine',
    providerName: 'Seller D',
    distanceKm: 3,
    price: 950,
    discountPercent: 18,
  ),
  Offer(
    id: 's3',
    title: 'Blood pressure monitor',
    providerName: 'Seller E',
    distanceKm: 3.4,
    price: 780,
    discountPercent: 10,
  ),
];
