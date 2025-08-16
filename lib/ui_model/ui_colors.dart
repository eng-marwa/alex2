import 'package:flutter/material.dart';

enum UiColorsState { active, inactive }

extension IconExtension on Widget {
  Color iconColor(UiColorsState state) {
    switch (state) {
      case UiColorsState.active:
        return Colors.indigo;
      case UiColorsState.inactive:
        return Colors.grey;
    }
  }
}
