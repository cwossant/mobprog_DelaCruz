import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobprog_delacruz/screens/detail_screen.dart';
import 'package:mobprog_delacruz/widgets/custom_info.dart';

void main() {
  testWidgets('Notification opens supplied details and back returns to list', (
    tester,
  ) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        builder: (_, child) => const MaterialApp(
          home: Scaffold(
            body: CustomInfo(
              name: 'Test Author',
              post: 'Test post',
              description: 'Liked your post',
              date: 'October 10, 2023',
              numOfLikes: 12,
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Test Author'));
    await tester.pumpAndSettle();
    expect(find.byType(DetailScreen), findsOneWidget);
    expect(find.text('October 10, 2023'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(CustomInfo), findsOneWidget);
  });
}
