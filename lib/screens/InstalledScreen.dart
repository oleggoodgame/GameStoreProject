import 'package:flutter/material.dart';
import 'package:gamestore/model/game.dart';
import 'package:gamestore/screens/GameScreen.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:gamestore/widgets/GameItemTrait.dart';
import 'package:transparent_image/transparent_image.dart';

class Installedscreen extends StatelessWidget {
  const Installedscreen({
    super.key,
    required this.favoriteGames,
    required this.onToggleFavorite,
    required this.onIcon,
    required this.OnDownloaded,
  });

  final List<Game> favoriteGames;
  final void Function(Game game) onToggleFavorite;
  final bool Function(Game game) onIcon;
  final void Function(Game meal) OnDownloaded;

  void _selectGame(BuildContext context, Game game) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => GameScreen(
          game: game,
          onToggleFavorite: onToggleFavorite,
          onIcon: onIcon,
          OnDownloaded: OnDownloaded,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (favoriteGames.isEmpty) {
      return Center(
        child: Text('You nothing download', style: Theme.of(context).textTheme.titleLarge,),
      );
    }

    return ListView.builder(
      itemCount: favoriteGames.length,
      itemBuilder: (ctx, index) {
        final game = favoriteGames[index];
        return Card(
          margin: const EdgeInsets.all(12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          clipBehavior:
              Clip.antiAlias, // щоб зображення обрізалося по краях Card
          child: InkWell(
            onTap: () {
              _selectGame(context, game);
            },
            child: SizedBox(
              height: 180,
              width: double.infinity,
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
                    top: 0,
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      color: Colors.black54,
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 12,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              game.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                showRatingStar(game.rating),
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
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget showRatingStar(double rating) {
    return RatingBarIndicator(
      rating: rating,
      itemBuilder: (context, index) =>
          const Icon(Icons.star, color: Colors.amber),
      itemCount: 10,
      itemSize: 10.0,
      direction: Axis.horizontal,
    );
  }
}
