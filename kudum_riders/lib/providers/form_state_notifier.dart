import 'package:flutter_riverpod/flutter_riverpod.dart';

class FormErrorStateNotifier extends StateNotifier<Map<String, List<String>>> {
  FormErrorStateNotifier() : super({});

  // Add an error for a specific field
  void addError(String field, String message) {
    state = {
      ...state,
      field: (state[field] ?? [])..add(message),
    };
  }

  // Clear all errors for a specific field
  void clearErrors(String field) {
    state = {
      ...state,
      field: [],
    };
  }

  // Clear all errors
  void clearAllErrors() {
    state = {};
  }
}
