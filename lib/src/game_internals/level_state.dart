// Copyright 2022, the Flutter project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:flutter/foundation.dart';

/// An extremely silly example of a game state.
///
/// Tracks only a single variable, [progress]. Calls [onWin] when the
/// level ends and [onFail] when [progress] does not reach [goal].
class LevelState extends ChangeNotifier {
  final void Function(int value) onWin;

  final VoidCallback onFail;

  final int goal;

  final bool isRandom;

  LevelState({
    required this.onWin,
    required this.onFail,
    this.goal = 100,
    this.isRandom = false,
  });

  int _progress = 0;

  int get progress => _progress;

  void setProgress(int value) {
    _progress = value;
    notifyListeners();
  }

  void evaluate() {
    // En el nivel aleatorio solo hay un intento: siempre termina
    if (isRandom || _progress >= goal) {
      onWin(_progress);
    } else {
      onFail();
    }
  }
}
