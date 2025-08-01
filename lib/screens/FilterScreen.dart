import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gamestore/provider/filterProvider.dart';
import 'package:gamestore/provider/themeProvider.dart';

class FiltersScreen extends ConsumerStatefulWidget {
  const FiltersScreen({super.key});

  @override
  ConsumerState<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends ConsumerState<FiltersScreen> {
  late bool _filterSet;

  @override
  void initState() {
    super.initState();
    final currentFilters = ref.read(filtersProvider);
    _filterSet = currentFilters[Filter.changeStyle]!;
  }

  void _toggleSwitch(bool isChecked) {
    setState(() {
      _filterSet = isChecked;
    });

    // оновлення фільтра
    ref.read(filtersProvider.notifier).setFilter(Filter.changeStyle, isChecked);

    // оновлення теми
    ref.read(themeProvider.notifier).toggle(isChecked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Filters')),
      body: Column(
        children: [
          SwitchListTile(
            value: _filterSet,
            onChanged: _toggleSwitch,
            title: Text(
              _filterSet ? 'Switch to Light Theme' : 'Switch to Dark Theme',
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            subtitle: Text(
              _filterSet
                  ? 'Currently using Dark Theme'
                  : 'Currently using Light Theme',
              style: Theme.of(context).textTheme.labelMedium!.copyWith(
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            activeColor: Theme.of(context).colorScheme.tertiary,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
          ),
        ],
      ),
    );
  }
}
