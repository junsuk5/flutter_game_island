import 'package:flame/game.dart';
import 'package:flutter_game_island/scene/home/home_scene.dart';
import 'package:flutter_game_island/scene/play/play_scene.dart';

class MyGame extends FlameGame {
  late final RouterComponent router;

  @override
  Future<void> onLoad() async {
    router = RouterComponent(
      initialRoute: 'home',
      routes: {
        'home': Route(HomeScene.new),
        'play': Route(PlayScene.new),
      },
    );
    add(router);
  }
}
