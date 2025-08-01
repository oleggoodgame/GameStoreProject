import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:gamestore/data/data.dart';

final gameProvider = Provider((ref) {
  return games;
});