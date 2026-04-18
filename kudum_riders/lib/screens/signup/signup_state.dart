import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riders_app/providers/form_state_notifier.dart';

// Generic error provider
final signUpErrorProvider = StateNotifierProvider<FormErrorStateNotifier, Map<String, List<String>>>(
  (ref) => FormErrorStateNotifier(),
);
