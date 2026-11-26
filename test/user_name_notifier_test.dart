import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_fotos_drive/presentation/providers/photo_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('setName guarda nombre completo con espacios', () async {
    SharedPreferences.setMockInitialValues({});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final notifier = container.read(userNameProvider.notifier);
    await notifier.setName('Armando Cuéllar');

    expect(container.read(userNameProvider), 'Armando Cuéllar');
  });

  test('load recupera nombre guardado', () async {
    SharedPreferences.setMockInitialValues({'userName': 'Arman'});
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await container.read(userNameProvider.notifier).load();

    expect(container.read(userNameProvider), 'Arman');
  });
}
