import 'package:get/get.dart';
import 'package:tetris_game/feature/game/game_controller.dart';
import 'package:tetris_game/feature/game/game_screen.dart';
import 'package:tetris_game/feature/home/home_controller.dart';
import 'package:tetris_game/feature/home/home_screen.dart';

part 'app_routes.dart';

class AppPages {
  static final List<GetPage<dynamic>> routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => HomeScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => HomeController())),
    ),
    GetPage(
      name: Routes.GAME,
      page: () => GameScreen(),
      binding: BindingsBuilder(() => Get.lazyPut(() => GameController())),
    ),
  ];
}
