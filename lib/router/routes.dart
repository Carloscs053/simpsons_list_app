import 'package:go_router/go_router.dart';
import 'package:simpsons_lista/presentation/screens/episodios_screen.dart';
import 'package:simpsons_lista/presentation/screens/home_screen.dart';
import 'package:simpsons_lista/presentation/screens/personajes_screen.dart';

final appRoutes = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
    GoRoute(
      path: '/personajes',
      builder: (context, state) => const PersonajesScreen(),
    ),
    GoRoute(
      path: '/episodios',
      builder: (context, state) => const EpisodiosScreen(),
    ),
  ],
);
