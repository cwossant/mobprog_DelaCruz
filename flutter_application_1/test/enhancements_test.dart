import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobprog_delacruz/screens/detail_screen.dart';
import 'package:mobprog_delacruz/screens/notification_screen.dart';
import 'package:mobprog_delacruz/widgets/custom_info.dart';
import 'package:mobprog_delacruz/widgets/post_card.dart';

Widget app(Widget child) => ScreenUtilInit(
  designSize: const Size(412, 715),
  builder: (_, _) => MaterialApp(home: Scaffold(body: child)),
);

void main() {
  testWidgets(
    'Post opens details with content and increments on every like tap',
    (tester) async {
      await tester.pumpWidget(
        app(
          const SingleChildScrollView(
            child: PostCard(
              userName: 'Author',
              postContent: 'Hello from the feed',
              date: 'October 11',
              numLikes: 2000,
            ),
          ),
        ),
      );
      await tester.tap(find.text('Hello from the feed'));
      await tester.pumpAndSettle();
      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('Hello from the feed'), findsOneWidget);
      expect(find.text('October 11'), findsOneWidget);
      await tester.tap(find.text('2000'));
      await tester.pump();
      expect(find.text('2001'), findsOneWidget);
      await tester.tap(find.text('2001'));
      await tester.pump();
      expect(find.text('2002'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Notifications show supplied photo and fallback when no photo exists',
    (tester) async {
      await tester.pumpWidget(app(const NotificationScreen()));
      await tester.pumpAndSettle();
      final photoRow = find.ancestor(
        of: find.text('Jamal'),
        matching: find.byType(CustomInfo),
      );
      final emptyRow = find.ancestor(
        of: find.text('Steve Rogers'),
        matching: find.byType(CustomInfo),
      );
      expect(
        find.descendant(of: photoRow, matching: find.byType(Image)),
        findsOneWidget,
      );
      expect(
        find.descendant(of: emptyRow, matching: find.byIcon(Icons.person)),
        findsOneWidget,
      );
      await tester.tap(find.text('Jamal'));
      await tester.pumpAndSettle();
      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('December 1, 2023'), findsOneWidget);
      expect(find.text('1000'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Zero likes becomes one and a missing avatar falls back to a person',
    (tester) async {
      await tester.pumpWidget(
        app(
          const CustomInfo(
            name: 'No photo',
            post: 'A post',
            description: 'Description',
            avatarImage: '',
          ),
        ),
      );
      expect(find.byIcon(Icons.person), findsOneWidget);
      await tester.tap(find.text('No photo'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Like'));
      await tester.pump();
      expect(find.text('1'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
