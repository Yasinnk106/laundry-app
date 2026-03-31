import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laundry_app/app/laundry_app.dart';

void main() {
  testWidgets('renders onboarding and navigates through key laundry surfaces', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(430, 932));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const LaundryApp());
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.textContaining('Take Care of'), findsOneWidget);
    expect(find.text('Manage Your Laundry'), findsOneWidget);

    await tester.tap(find.text('Manage Your Laundry'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('Hi, Aaron'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Pickup & delivery'), findsOneWidget);

    await tester.tap(find.text('See all'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Service catalog'), findsOneWidget);

    await tester.tap(find.text('Pressing'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Service catalog'), findsNothing);

    await tester.tap(find.text('Orders'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Real-time order tracking'), findsOneWidget);
    expect(find.text('Quality inspection photos'), findsOneWidget);

    await tester.tap(find.text('Search'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Subscription plans'), findsOneWidget);
    expect(find.text('Corporate account management'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Luma');
    await tester.pump();

    expect(find.text('Luma Fabric Studio'), findsOneWidget);
    expect(find.text('UrbanWash Laundry Hub'), findsNothing);

    await tester.tap(find.text('Intel'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Laundry intelligence'), findsOneWidget);
    expect(find.text('AI stain detection'), findsWidgets);
    expect(find.text('Sustainable operations dashboard'), findsWidgets);
  });
}
