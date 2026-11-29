import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medlink/features/home/data/mock_offers.dart';
import 'package:medlink/features/home/presentation/widgets/offers_section.dart';

void main() {
  testWidgets('shows the seller offers with the Used chip', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: OffersSection(title: 'Seller offers', offers: mockSellerOffers),
        ),
      ),
    );

    expect(find.text('Seller offers'), findsOneWidget);
    expect(find.text('Wheelchair, standard'), findsOneWidget);
    expect(find.text('Seller B · 2.4 km'), findsOneWidget);
    expect(find.text('EGP 1800'), findsOneWidget);
    expect(find.text('Used'), findsOneWidget);
  });
}
