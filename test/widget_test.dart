import 'package:certify/app/certify_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows splash first then onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CertifyApp());

    expect(find.text('Certify'), findsOneWidget);
    expect(find.text('Secure certificate verification'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    expect(find.text('Trusted digital certificates'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
  });

  testWidgets('opens login from onboarding', (WidgetTester tester) async {
    await tester.pumpWidget(const CertifyApp());

    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Login with Google'), findsOneWidget);
  });

  testWidgets('opens register from login', (WidgetTester tester) async {
    await tester.pumpWidget(const CertifyApp());

    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);
    expect(find.text('Request admin access'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
  });

  testWidgets('opens admin access request from register', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CertifyApp());

    await tester.pump(const Duration(milliseconds: 1900));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Request admin access'));
    await tester.tap(find.text('Request admin access'));
    await tester.pumpAndSettle();

    expect(find.text('Request admin access'), findsOneWidget);
    expect(find.text('Organization type'), findsOneWidget);
    expect(find.text('Organization name'), findsOneWidget);
    expect(find.text('Reason'), findsNothing);
    expect(find.text('Submit request'), findsOneWidget);
  });
}
