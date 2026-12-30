import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:google_pay/main.dart';

void main() {
  testWidgets('HomeScreen renders sections and opens RechargeScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Safe, simple,\nflexible loans'), findsOneWidget);
    expect(find.text('People'), findsOneWidget);
    expect(find.text('Bills & recharges'), findsOneWidget);
    expect(find.text('Businesses'), findsOneWidget);
    expect(find.text('Manage your money'), findsOneWidget);

    // Tap the top "Mobile recharge" quick action to navigate to RechargeScreen.
    await tester.tap(find.text('Mobile\nrecharge').first);
    await tester.pumpAndSettle();

    expect(find.text('Your checklist (3)'), findsOneWidget);
    expect(find.text('Payment categories'), findsOneWidget);

    // Go back to Home using the back arrow icon.
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
  });

  testWidgets('You tab displays ProfileScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('You'));
    await tester.pumpAndSettle();

    expect(find.text('Alex Mercer'), findsOneWidget);
    expect(find.text('Set up payment methods 2/3'), findsOneWidget);
    expect(find.text('Your QR code'), findsOneWidget);
  });

  testWidgets('Money tab displays MoneyScreen and checks  balance via PIN', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Money'));
    await tester.pumpAndSettle();

    expect(find.text('Axis Bank ••••6490'), findsOneWidget);
    expect(find.text('CIBIL score'), findsOneWidget);
    expect(find.text('Credits for you'), findsOneWidget);
    expect(find.text('Transaction history'), findsOneWidget);

    await tester.tap(find.text('Check balance').first);
    await tester.pumpAndSettle();

    expect(find.text('ENTER ANY 4-DIGIT  PIN'), findsOneWidget);
    await tester.tap(find.text('1'));
    await tester.tap(find.text('2'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('4'));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.check_circle_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    await tester.pumpAndSettle();

    expect(find.text(' BALANCE • SAMPLE DATA ONLY'), findsOneWidget);
    expect(find.text('₹4,310.00'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.text('₹4,310.00 ()'), findsOneWidget);
  });

  testWidgets('Home opens BankTransferScreen with both tabs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Bank\ntransfer'));
    await tester.pumpAndSettle();

    expect(find.text("Receiver's bank details"), findsOneWidget);
    expect(find.text('Recent transfers'), findsOneWidget);

    await tester.tap(find.text('To self'));
    await tester.pumpAndSettle();

    expect(find.text('Self transfer'), findsOneWidget);
    expect(find.text('Add bank account'), findsOneWidget);
  });

  testWidgets('Home opens PayAnyoneScreen and filters contacts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Pay\nanyone'));
    await tester.pumpAndSettle();

    expect(find.text('Pay anyone'), findsOneWidget);
    expect(find.text('All people on UPI'), findsOneWidget);
    expect(find.text('Adrian Cole'), findsOneWidget);
  });

  testWidgets('Home opens ScannerScreen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Scan any\nQR code'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Upload from gallery'), findsOneWidget);
    expect(find.text('Scan any QR code to pay'), findsOneWidget);
  });

  testWidgets('Home search bar opens SearchScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(
      find.text('Pay friends and merchants'),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();

    expect(find.text('Suggested categories'), findsOneWidget);
    expect(find.text('Airtel Prepaid8723'), findsOneWidget);
    expect(find.text('Ruben Bator'), findsOneWidget);
  });

  testWidgets('Profile opens MyQrScreen and switches bank', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('You'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Your QR code'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Your QR code'));
    await tester.pumpAndSettle();

    expect(find.text('Alex Mercer'), findsOneWidget);
    expect(find.text('Open scanner'), findsOneWidget);
    expect(find.text('Share QR code'), findsOneWidget);
    expect(find.text('Axis Bank 6490'), findsOneWidget);
  });

  testWidgets('Action tap shows red  error-state snackbar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Apply now').first);
    await tester.pumpAndSettle();

    expect(find.text(''), findsOneWidget);
    expect(find.text('Account frozen (sample UI)'), findsOneWidget);
  });

  testWidgets('Money opens TransactionHistory and PaymentDetails', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Money'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('See all'));
    await tester.tap(find.text('See all'));
    await tester.pumpAndSettle();

    expect(find.text('Transaction history'), findsOneWidget);
    await tester.tap(find.text('Emerson Bator'));
    await tester.pumpAndSettle();

    expect(find.text(' RECEIPT • SAMPLE DATA ONLY'), findsOneWidget);
    await tester.tap(find.text('Axis Bank ••••6490'));
    await tester.pumpAndSettle();
    expect(find.text('Payment started ()'), findsOneWidget);
  });

  testWidgets('Home contact opens ChatScreen and Pay opens MoneyTransfer', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.ensureVisible(find.text('Zaire'));
    await tester.tap(find.text('Zaire'));
    await tester.pumpAndSettle();

    expect(find.text('Payment to Zaire'), findsOneWidget);
    await tester.tap(find.text('Pay'));
    await tester.pumpAndSettle();

    expect(find.text('Paying Zaire'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '100000');
    await tester.pumpAndSettle();
    expect(find.text('100000'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, '100001');
    await tester.pumpAndSettle();
    expect(find.text('Maximum ₹1,00,000 allowed'), findsOneWidget);
  });

  testWidgets('Profile Rewards opens RewardsScreen and RedeemOfferScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('You'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rewards earned'));
    await tester.pumpAndSettle();

    expect(find.text('₹ 120.90 total rewards'), findsOneWidget);
    await tester.tap(find.text('Get now'));
    await tester.pumpAndSettle();

    expect(find.text('IndiGo Airlines'), findsOneWidget);
    await tester.tap(find.text('Get code'));
    await tester.pumpAndSettle();
    expect(find.text('FLY50'), findsOneWidget);
  });

  testWidgets('Payment flow shows PaymentFailedScreen and adds chat bubble', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.ensureVisible(find.text('Zaire'));
    await tester.tap(find.text('Zaire'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pay'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).first, '500');
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.arrow_forward_rounded));
    await tester.pumpAndSettle();

    // Enter any 4-digit  PIN.
    await tester.tap(find.text('1'));
    await tester.tap(find.text('2'));
    await tester.tap(find.text('3'));
    await tester.tap(find.text('4'));
    await tester.pump();
    await tester.tap(find.byIcon(Icons.check_circle_rounded));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pumpAndSettle();

    expect(find.text('Payment failed'), findsOneWidget);
    expect(find.text(' TRANSACTION • NOT A REAL PAYMENT'), findsOneWidget);

    await tester.tap(find.text('Back to chat'));
    await tester.pumpAndSettle();

    expect(find.text('₹500'), findsOneWidget);
    expect(find.text('Failed • Account frozen ()'), findsOneWidget);
  });
}
