import 'package:go_router/go_router.dart';
import '../../presentation/screens/main_screen.dart';
import '../../presentation/screens/detail_screen.dart';
import '../../presentation/screens/filter_screen.dart';
import '../../data/models/place_model.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MainScreen(),
    ),
    GoRoute(
      path: '/filter',
      builder: (context, state) => const FilterScreen(),
    ),
    GoRoute(
      path: '/detail',
      builder: (context, state) {
        final place = state.extra as PlaceModel;
        return DetailScreen(place: place);
      },
    ),
  ],
);