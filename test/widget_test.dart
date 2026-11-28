import 'package:flutter_test/flutter_test.dart';
import 'package:assignment_two_flutter_ui/main.dart';

void main() {
  testWidgets('Navigates across all 4 pages using bottom nav',
      (WidgetTester tester) async {
    await tester.pumpWidget(const StudentPlannerApp());

    // Page 1: Home
    expect(find.text('Natascha Sarker Orin'), findsOneWidget);
    expect(find.text("TODAY'S STUDY GOAL"), findsOneWidget);

    // Page 2: Tasks
    await tester.tap(find.text('Tasks'));
    await tester.pumpAndSettle();
    expect(find.text('TODAY · FRI, 13 NOV'), findsOneWidget);

    // Page 3: Profile
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('2230160@iub.edu.bd'), findsOneWidget);
    expect(find.text('12th'), findsOneWidget);

    // Page 4: Progress
    await tester.tap(find.text('Progress'));
    await tester.pumpAndSettle();
    expect(find.text('CSE 464 · Mobile Dev'), findsOneWidget);
  });
}
