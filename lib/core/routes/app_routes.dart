part of "app_pages.dart";

abstract class Routes {
  Routes._();
  static const UNKNOWN_404 = _Paths.UNKNOWN_404;

  //Home
  static const HOME = _Paths.HOME;

  //game
  static const GAME = _Paths.GAME;
}

abstract class _Paths {
  static const UNKNOWN_404 = '/404';

  //Home
  static const HOME = '/home';

  //game
  static const GAME = '/game';
}
