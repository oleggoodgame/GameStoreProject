import 'package:flutter/material.dart';
import 'package:gamestore/model/game.dart';
import 'package:gamestore/screens/GameScreen.dart';
import 'package:gamestore/widgets/GridListItem.dart';

class GridlistScreen extends StatelessWidget {
  const GridlistScreen({
    super.key,
    required this.games,
    required this.onToggleFavorite,
    required this.onIcon,
    required this.OnDownloaded
  });

  final List<Game> games;
  final void Function(Game meal) onToggleFavorite;
  final void Function(Game meal) OnDownloaded;
  
  final bool Function(Game game) onIcon;
  void _selectCategory(BuildContext context, Game game) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => GameScreen(
          game: game,
          onToggleFavorite: onToggleFavorite,
          onIcon: onIcon,
          OnDownloaded: OnDownloaded,
        ),
      ),
    ); // Navigator.push(context, route)
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(5),
      itemCount: games.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 3 / 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (ctx, index) => Gridlistitem(
        game: games[index],
        onSelectGame: (game) {
          _selectCategory(context, game);
        },
      ),
    );
  }
}
