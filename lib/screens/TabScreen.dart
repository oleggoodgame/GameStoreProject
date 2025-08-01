import 'package:flutter/material.dart';
import 'package:gamestore/model/game.dart';
import 'package:gamestore/provider/filterProvider.dart';
import 'package:gamestore/screens/FavoriteScreen.dart';
import 'package:gamestore/screens/FilterScreen.dart';
import 'package:gamestore/screens/GridList.dart';
import 'package:gamestore/data/data.dart';
import 'package:gamestore/screens/InstalledScreen.dart';
import 'package:gamestore/widgets/MainDrawer.dart';

class TabScreen extends StatefulWidget {
  const TabScreen({
    super.key
  });


  @override
  State<TabScreen> createState() {
    return _TabScreenState();
  }
}

class _TabScreenState extends State<TabScreen> {
  int _selectedPageIndex = 0;
  Icon icon = Icon(Icons.star_border);
  final List<Game> _favoriteGames = [];
  final List<Game> _downloadedGames = [];

  @override
  Widget build(BuildContext context) {
    Widget activePage = GridlistScreen(
      games: games,
      onToggleFavorite: _toggleFavoriteStatus,
      OnDownloaded: _toggleDownloadedStatus,
      onIcon: _onIcon,
    );
    var activePageTitle = 'Categories';

    if (_selectedPageIndex == 1) {
      activePage = Installedscreen(
        favoriteGames: _downloadedGames,
        onToggleFavorite: _toggleFavoriteStatus,
        onIcon: _onIcon,
        OnDownloaded: _toggleDownloadedStatus,
      );
      activePageTitle = 'Downloaded';
    } else if (_selectedPageIndex == 2) {
      activePage = FavoriteScreen(
        favoriteGames: _favoriteGames,
        onToggleFavorite: _toggleFavoriteStatus,
        onIcon: _onIcon,
        OnDownloaded: _toggleDownloadedStatus,
      );
      activePageTitle = 'Favorites';
    }

    return Scaffold(
      appBar: AppBar(title: Text(activePageTitle)),
      drawer: MainDrawer(onSelectScreen: _setScreen),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.gamepad),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.download),
            label: 'Downloaded',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: 'Favorites'),
        ],
      ),
    );
  }

  void _showInfoMessage(String message) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
    if (identifier == 'settings') {
      await Navigator.of(context).push<Map<Filter, bool>>(
        MaterialPageRoute(
          builder: (ctx) => const FiltersScreen(),
        ),
      );
    }
  }

  // void _setScreen(String identifier) async {
  //   Navigator.of(context).pop();

  //   if (identifier == 'settings') {
  //     final result = await Navigator.of(context).push<Map<Filter, bool>>(
  //       MaterialPageRoute(
  //         builder: (ctx) => FiltersScreen(
  //           currentFilters: _selectedFilters,
  //           onApplyFilters: (_) {}, // тимчасово порожній, бо не використовуємо
  //         ),
  //       ),
  //     );

  //     if (result != null) {
  //       setState(() {
  //         _selectedFilters = result;
  //       });

  //       // Ось тут — викликаємо зміну теми:
  //       widget.onChangeTheme(result[Filter.changeStyle] ?? false);
  //     }
  //   }
  // }

  void _toggleFavoriteStatus(Game game) {
    final isExisting = _favoriteGames.contains(game);

    if (isExisting) {
      setState(() {
        icon = Icon(Icons.star_border);

        _favoriteGames.remove(game);
      });

      _showInfoMessage('Game is no longer a favorite.');
    } else {
      setState(() {
        icon = Icon(Icons.star);
        _favoriteGames.add(game);
        _showInfoMessage('Marked as a favorite!');
      });
    }
  }

  void _toggleDownloadedStatus(Game game) {
    final isExisting = _downloadedGames.contains(game);
    if (isExisting) {
      setState(() {
        game.downloaded = false;

        icon = Icon(Icons.star_border);

        _downloadedGames.remove(game);
      });

      _showInfoMessage('Game uninstalled!');
    } else {
      setState(() {
        game.downloaded = true;

        icon = Icon(Icons.star);
        _downloadedGames.add(game);
        _showInfoMessage('game downloaded');
      });
    }
  }

  bool _onIcon(Game game) {
    final isExisting = _favoriteGames.contains(game);

    if (isExisting) {
      return false;
    } else {
      return true;
    }
  }
}
