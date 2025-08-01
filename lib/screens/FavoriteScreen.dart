import 'package:flutter/material.dart';
import 'package:gamestore/model/game.dart';
import 'package:gamestore/screens/GameScreen.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({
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
      return  Center(
        child: Text('No favorite games yet', style: Theme.of(context).textTheme.titleLarge,),
      );
    }

    return ListView.builder(
      itemCount: favoriteGames.length,
      itemBuilder: (ctx, index) {
        final game = favoriteGames[index];
        return Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: InkWell(
            onTap: () => _selectGame(context, game),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Image.network(
                    game.urlPhoto,
                    width: 80,
                    height: 80,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          game.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        showRatingStar(game.rating),
                        const SizedBox(height: 4),
                        Text('\$${game.price.toStringAsFixed(2)}'),
                        const SizedBox(height: 4),
                        Text(
                          'Downloaded: ${game.downloaded ? "Yes" : "No"}',
                          style: TextStyle(
                            color: game.downloaded ? Colors.green : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      onIcon(game) ? Icons.star_border : Icons.star,
                      color: Colors.amber,
                    ),
                    onPressed: () => onToggleFavorite(game),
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
