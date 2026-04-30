import 'package:bb_demo/app/budget_bro_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_svg/flutter_svg.dart';

void main() {
  testWidgets('shows the BudgetBro splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const BudgetBroApp());

    expect(find.text('BudgetBro.'), findsOneWidget);
    expect(find.text('Backpack. Budget. Bro'), findsOneWidget);
    expect(find.text('Sign in with Google'), findsOneWidget);
    expect(find.text('Sign in with Apple'), findsOneWidget);
    expect(find.text('or Sign up with email'), findsOneWidget);
    expect(find.byType(SvgPicture), findsNWidgets(2));
  });
}
