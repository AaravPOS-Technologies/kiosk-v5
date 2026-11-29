import 'package:aarav_pos/core/app_strings.dart';
import 'package:aarav_pos/widgets/catalog_search_delegate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('search returns a selected matching catalog item', (
    tester,
  ) async {
    Future<String?>? searchResult;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Builder(
            builder: (context) => IconButton(
              tooltip: AppStrings.search,
              onPressed: () {
                searchResult = showSearch<String?>(
                  context: context,
                  delegate: CatalogSearchDelegate<String>(
                    items: const ['Hair Cut', 'Massage'],
                    titleFor: (item) => item,
                  ),
                );
              },
              icon: const Icon(Icons.search),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byTooltip(AppStrings.search));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'hair');
    await tester.pumpAndSettle();

    expect(find.text('Hair Cut'), findsOneWidget);
    expect(find.text('Massage'), findsNothing);

    await tester.tap(find.text('Hair Cut'));
    await tester.pumpAndSettle();

    expect(await searchResult, 'Hair Cut');
  });
}
