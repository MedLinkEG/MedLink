import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medlink/features/home/domain/offer.dart';
import 'package:medlink/features/home/presentation/widgets/offer_card.dart';

const _offer = Offer(
  id: 'o1',
  title: 'Vitamin C 1000 mg',
  providerName: 'Pharmacy A',
  distanceKm: 0.8,
  price: 120,
  discountPercent: 15,
);

const _noSaleOffer = Offer(
  id: 'o2',
  title: 'Glucose test strips',
  providerName: 'Pharmacy B',
  distanceKm: 1.6,
  price: 85.5,
);

const _usedOffer = Offer(
  id: 'o3',
  title: 'Wheelchair, standard',
  providerName: 'Seller B',
  distanceKm: 2.4,
  price: 450,
  discountPercent: 12,
  isUsed: true,
);

const _photoOffer = Offer(
  id: 'o4',
  title: 'Digital thermometer',
  providerName: 'Pharmacy C',
  distanceKm: 2.1,
  price: 95,
  imageUrl: 'https://example.invalid/thermometer.jpg',
);

void main() {
  Future<void> pumpCard(
    WidgetTester tester,
    Offer offer, {
    VoidCallback? onTap,
  }) {
    return tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              height: OfferCard.heightFor(1),
              child: OfferCard(offer: offer, width: 150, onTap: onTap),
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('shows the discount, title, provider and price', (tester) async {
    await pumpCard(tester, _offer);

    expect(find.text('-15%'), findsOneWidget);
    expect(find.text('Vitamin C 1000 mg'), findsOneWidget);
    expect(find.text('Pharmacy A · 0.8 km'), findsOneWidget);
    expect(find.text('EGP 120'), findsOneWidget);
  });

  testWidgets('shows decimals only when the price has them', (tester) async {
    await pumpCard(tester, _noSaleOffer);

    expect(find.text('EGP 85.50'), findsOneWidget);
  });

  testWidgets('hides the discount chip when the item is not on sale', (
    tester,
  ) async {
    await pumpCard(tester, _noSaleOffer);

    expect(find.textContaining('%'), findsNothing);
  });

  testWidgets('shows the Used chip only for used items', (tester) async {
    await pumpCard(tester, _offer);
    expect(find.text('Used'), findsNothing);

    await pumpCard(tester, _usedOffer);
    expect(find.text('Used'), findsOneWidget);
  });

  testWidgets('shows a placeholder icon when there is no photo', (
    tester,
  ) async {
    await pumpCard(tester, _offer);

    expect(find.byIcon(Icons.medication_outlined), findsOneWidget);
  });

  testWidgets('falls back to the placeholder when the photo fails', (
    tester,
  ) async {
    await pumpCard(tester, _photoOffer);
    await tester.pump();

    expect(find.byIcon(Icons.medication_outlined), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('reports taps', (tester) async {
    var taps = 0;
    await pumpCard(tester, _offer, onTap: () => taps++);

    await tester.tap(find.text('Vitamin C 1000 mg'));

    expect(taps, 1);
  });
}
