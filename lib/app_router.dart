import 'package:auth_crud_user/presentation/login/login_screen.dart';
import 'package:auth_crud_user/presentation/users/add_edit/user_add_edit_screen.dart';
import 'package:auth_crud_user/presentation/users/detail/user_detail.dart';
import 'package:auth_crud_user/presentation/users/user_list_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  initialLocation: LoginScreen.route,
  routes: [
    GoRoute(
      path: LoginScreen.route,
      name: LoginScreen.name,
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: UserListScreen.route,
      name: UserListScreen.name,
      builder: (context, state) => const UserListScreen(),
      routes: [
        GoRoute(
          path: UserAddEditScreen.routeAdd,
          name: UserAddEditScreen.nameAdd,
          builder: (context, state) => const UserAddEditScreen(),
        ),
        GoRoute(
          path: UserAddEditScreen.routeEdit,
          name: UserAddEditScreen.nameEdit,
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return UserAddEditScreen(id: id);
          },
        ),
        GoRoute(
          path: UserDetail.route,
          name: UserDetail.name,
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return UserDetail(id: id);
          },
        ),
      ]
    ),
  ],
);
