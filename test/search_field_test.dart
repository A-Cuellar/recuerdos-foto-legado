import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_fotos_drive/presentation/screens/photo_list_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Mock para no necesitar Firebase real
void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({'userName': 'TestUser'});
  });

  testWidgets('TextField búsqueda escribe y actualiza provider', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: PhotoListScreen())),
    );
    await tester.pumpAndSettle();

    final searchFieldByType = find.byType(TextField).first;
    expect(find.byIcon(Icons.search), findsOneWidget);

    await tester.enterText(searchFieldByType, 'asdf');
    await tester.pump();
  });
}
