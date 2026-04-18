import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riders_app/providers/form_state_notifier.dart';

final loginErrorProvider = StateNotifierProvider<FormErrorStateNotifier, Map<String, List<String>>>(
  (ref) => FormErrorStateNotifier(),
);
