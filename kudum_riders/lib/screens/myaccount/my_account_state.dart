import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riders_app/models/user_model.dart';
import 'package:riders_app/providers/base_providers.dart';
import 'package:riders_app/providers/form_state_notifier.dart';

final updateErrorProvider = StateNotifierProvider<FormErrorStateNotifier, Map<String, List<String>>>(
  (ref) => FormErrorStateNotifier(),
);
