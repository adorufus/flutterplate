import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/components/custom_dropdown.dart';

void main() {
  group('CustomDropdown Tests', () {
    setUpAll(() {
      // Initialize ScreenUtil for testing
      TestWidgetsFlutterBinding.ensureInitialized();
      Get.testMode = true;
    });

    Widget createTestApp(Widget child) {
      return ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            home: Scaffold(
              body: child,
            ),
          );
        },
        child: child,
      );
    }

    testWidgets('CustomDropdown displays label and hint correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        createTestApp(
          CustomDropdown<String>(
            label: 'Test Label',
            hint: 'Test Hint',
            items: ['Item 1', 'Item 2', 'Item 3'],
            selectedValue: null,
            onChanged: (value) {},
          ),
        ),
      );

      expect(find.text('Test Label'), findsOneWidget);
      expect(find.text('Test Hint'), findsOneWidget);
    });

    testWidgets('CustomDropdown shows required asterisk when isRequired is true', (WidgetTester tester) async {
      await tester.pumpWidget(
        createTestApp(
          CustomDropdown<String>(
            label: 'Required Field',
            hint: 'Select an option',
            items: ['Option 1', 'Option 2'],
            selectedValue: null,
            onChanged: (value) {},
            isRequired: true,
          ),
        ),
      );

      expect(find.text(' *'), findsOneWidget);
    });

    testWidgets('CustomDropdown displays selected value correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        createTestApp(
          CustomDropdown<String>(
            label: 'Test',
            hint: 'Select',
            items: ['Item 1', 'Item 2', 'Item 3'],
            selectedValue: 'Item 2',
            onChanged: (value) {},
          ),
        ),
      );

      expect(find.text('Item 2'), findsOneWidget);
      expect(find.text('Select'), findsNothing);
    });

    testWidgets('CustomDropdown shows error text when provided', (WidgetTester tester) async {
      await tester.pumpWidget(
        createTestApp(
          CustomDropdown<String>(
            label: 'Test',
            hint: 'Select',
            items: ['Item 1', 'Item 2'],
            selectedValue: null,
            onChanged: (value) {},
            errorText: 'This field is required',
          ),
        ),
      );

      expect(find.text('This field is required'), findsOneWidget);
    });

    testWidgets('CustomDropdown shows loading indicator when showLoading is true', (WidgetTester tester) async {
      await tester.pumpWidget(
        createTestApp(
          CustomDropdown<String>(
            label: 'Test',
            hint: 'Loading...',
            items: [],
            selectedValue: null,
            onChanged: (value) {},
            showLoading: true,
          ),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('CustomDropdown shows search hint when showSearchHint is true', (WidgetTester tester) async {
      await tester.pumpWidget(
        createTestApp(
          CustomDropdown<String>(
            label: 'Test',
            hint: 'Select',
            items: ['Item 1', 'Item 2'],
            selectedValue: null,
            onChanged: (value) {},
            showSearchHint: true,
          ),
        ),
      );

      expect(find.text('Masukkan kata kunci untuk melakukan pencarian'), findsOneWidget);
    });
  });
}
