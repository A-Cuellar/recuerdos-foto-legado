import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_fotos_drive/presentation/screens/photo_list_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Al iniciar sin nombre guardado, pide nombre', (tester) async {
    // Mock SharedPreferences vacío
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: PhotoListScreen())),
    );

    // Espera a que se ejecute initState + load()
    await tester.pumpAndSettle();

    // Debe aparecer el diálogo
    expect(find.text('¿Cómo te llamas?'), findsOneWidget);
    //expect(find.byType(TextField), findsOneWidget);
  });

  testWidgets('Al iniciar con nombre guardado, NO pide nombre', (tester) async {
    // Mock con nombre ya guardado "Arman"
    SharedPreferences.setMockInitialValues({'userName': 'Arman'});

    await tester.pumpWidget(
      const ProviderScope(child: MaterialApp(home: PhotoListScreen())),
    );

    await tester.pumpAndSettle();

    // NO debe aparecer el diálogo
    expect(find.text('¿Cómo te llamas?'), findsNothing);
  });
}
