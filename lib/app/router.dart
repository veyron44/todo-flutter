import 'package:go_router/go_router.dart';
import 'package:todo/features/todos/presentation/screen/addtodo.dart';
import 'package:todo/features/todos/presentation/screen/detail.dart';
import 'package:todo/features/todos/presentation/screen/todoscreen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const TodoScreen()),
    GoRoute(path: '/add', builder: (context, state) => const AddTodoScreen()),
    GoRoute(
      path: '/edit/:id',
      builder: (context, state) =>
          AddTodoScreen(todoId: state.pathParameters['id']),
    ),
    GoRoute(
      path: '/todo/:id',
      builder: (context, state) =>
          TodoDetailsScreen(id: state.pathParameters['id']!),
    ),
  ],
);
