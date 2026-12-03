import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hearai/core/auth/auth_controller_provider.dart';

Future<ProviderContainer> createContainer() async {
  final container = ProviderContainer();

  await container.read(authControllerProvider).init();

  return container;
}
