import 'package:flutter/material.dart';
import 'package:gamestore/widgets/GameItemTrait.dart';
import 'package:transparent_image/transparent_image.dart';

import 'package:gamestore/model/game.dart';

class Gridlistitem extends StatelessWidget {
  const Gridlistitem({
    super.key,
    required this.game,
    required this.onSelectGame,
  });

  final Game game;
  final void Function(Game game) onSelectGame;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      // clipBehavior: Clip.hardEdge, // Це каже Flutter'у: обрізай усе, що виходить за межі Card або Container, жорстко — не розмивай, не округлюй.

      elevation: 2,
      child: InkWell(
        onTap: () {
          onSelectGame(game);
        },
        child: AspectRatio(
          // Він зберігає співвідношення сторін дитини (child), незалежно від того, скільки місця доступно.
          aspectRatio: 3 / 2,
          child: Stack(
            children: [
              FadeInImage(
                placeholder: MemoryImage(kTransparentImage),
                image: NetworkImage(game.urlPhoto),
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: Colors.black54,
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 16,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        game.title,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Gameitemtrait(
                            icon: Icons.rate_review_outlined,
                            label: '${game.rating}/10',
                          ),
                          const SizedBox(width: 8),
                          Gameitemtrait(
                            icon: Icons.attach_money,
                            label: game.price.toString(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
