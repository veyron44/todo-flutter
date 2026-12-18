import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:todo/features/todos/domain/todo.dart';

// Filled with the real instance in main.dart
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(),
);

class TodoNotifier extends Notifier<List<Todo>> {
  static const _key = 'todos';

  @override
  List<Todo> build() {
    final prefs = ref.read(sharedPreferencesProvider);
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List;
    return list.map((e) => Todo.fromJson(e as Map<String, dynamic>)).toList();
  }

  void _save() {
    final raw = jsonEncode(state.map((t) => t.toJson()).toList());
    ref.read(sharedPreferencesProvider).setString(_key, raw);
  }

  void add(String title, String description) {
    final todo = Todo(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      description: description,
    );
    state = [todo, ...state];
    _save();
  }

  void update(String id, String title, String description) {
    state = [
      for (final t in state)
        if (t.id == id)
          t.copyWith(title: title, description: description)
        else
          t,
    ];
    _save();
  }

  void toggle(String id) {
    state = [
      for (final t in state)
        if (t.id == id) t.copyWith(isCompleted: !t.isCompleted) else t,
    ];
    _save();
  }

  void delete(String id) {
    state = state.where((t) => t.id != id).toList();
    _save();
  }

  void clearCompleted() {
    state = state.where((t) => !t.isCompleted).toList();
    _save();
  }
}

final todoProvider = NotifierProvider<TodoNotifier, List<Todo>>(
  TodoNotifier.new,
);
