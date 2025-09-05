import 'package:flame/components.dart';
import 'package:flame/input.dart';
import 'package:flutter_game_island/game.dart';

class HomeScene extends Component with HasGameReference<MyGame> {
  @override
  Future<void> onLoad() async {
    final background = await game.loadSprite('home_bg.png');
    final bgComponent = SpriteComponent(
      sprite: background,
      position: Vector2.zero(),
      size: game.size,
    );
    add(bgComponent);

    final playButtonSprite = await game.loadSprite('home_play_button.png');
    final playButton = ButtonComponent(
      button: SpriteComponent(
        sprite: playButtonSprite,
        size: Vector2(
          playButtonSprite.originalSize.x,
          playButtonSprite.originalSize.y,
        ),
      ),
      position: game.size / 2,
      anchor: Anchor.center,
      onPressed: () {
        game.router.pushNamed('play');
      },
    );
    add(playButton);
  }
}
