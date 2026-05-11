import 'package:go_router/go_router.dart';
import 'package:pokemon/src/views/details_view.dart';
import 'package:pokemon/src/views/home_view.dart';

final goRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => HomeView()),
    GoRoute(
      path: '/details',
      name: 'details',
      builder: (context, state) => DetailsView(),
    ),
  ],
);
