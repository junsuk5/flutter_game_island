import 'package:flame/components.dart';
import 'package:flutter_game_island/game.dart';

class PlayScene extends Component with HasGameReference<MyGame> {
  @override
  Future<void> onLoad() async {
    final background = await game.loadSprite('play_bg.png');
    final bgComponent = SpriteComponent(
      sprite: background,
      position: Vector2.zero(),
      size: game.size,
    );
    add(bgComponent);
  }
}
