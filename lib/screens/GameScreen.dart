import 'package:flutter/material.dart';
import 'package:gamestore/model/game.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({
    super.key,
    required this.game,
    required this.onToggleFavorite,
    required this.onIcon,
    required this.OnDownloaded,
  });

  final Game game;
  final void Function(Game game) onToggleFavorite;
  final bool Function(Game game) onIcon;
  final void Function(Game meal) OnDownloaded;
  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  bool isDownloading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.game.title),
        actions: [
          IconButton(
            onPressed: () {
              widget.onToggleFavorite(widget.game);
              setState(() {});
            },
            icon: widget.onIcon(widget.game)
                ? const Icon(Icons.star_border)
                : const Icon(Icons.star),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.network(
              widget.game.urlPhoto,
              height: 300,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 14),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.game.title,
                textAlign: TextAlign.center,
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                showRatingStar(widget.game.rating),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.attach_money, color: Colors.green),
                    const SizedBox(width: 4),
                    Text('${widget.game.price.toStringAsFixed(2)}', style: Theme.of(context).textTheme.titleSmall,),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Description',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                widget.game.description,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            const SizedBox(height: 30),
            Center(
              child: isDownloading
                  ? const CircularProgressIndicator()
                  : widget.game.downloaded
                  ? ElevatedButton(
                      onPressed: () {
                        downloadGame(widget.game);
                      },
                      child: const Text("UNINSTALL"),// поміняти в майбутньому дизайн
                    )
                  : ElevatedButton(
                      onPressed: () {
                        downloadGame(widget.game);
                      },
                      child: const Text("DOWNLOAD"),// поміняти в майбутньому дизайн
                    ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget showRatingStar(double rating) {
    return RatingBarIndicator(
      rating: rating,
      itemBuilder: (context, index) =>
          const Icon(Icons.star, color: Colors.amber),
      itemCount: 10,
      itemSize: 20.0,
      direction: Axis.horizontal,
    );
  }


  void downloadGame(Game game) async {
    setState(() {
      isDownloading = true;
    });

    await Future.delayed(const Duration(seconds: 3));

    // Повідомляємо батьківський віджет, що гра завантажена
    widget.OnDownloaded(game);
   // mounted — це властивість State-класу, яка каже, чи ще існує зв’язок між State і його Widget'ом у дереві віджетів.           
    if (mounted) {
      setState(() {
        isDownloading = false;
      });
    }
  }
}
