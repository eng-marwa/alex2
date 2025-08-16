import 'package:flutter/material.dart';

enum MessageState { success, error, info, warning }

extension MessageStateExtension on MessageState {
  Color get backgroundColor {
    switch (this) {
      case MessageState.success:
        return Colors.green[100]!;
      case MessageState.error:
        return Colors.red[100]!;
      case MessageState.info:
        return Colors.blue[100]!;
      case MessageState.warning:
        return Colors.orange[100]!;
    }
  }

  Color get textColor {
    switch (this) {
      case MessageState.success:
        return Colors.green[900]!;
      case MessageState.error:
        return Colors.red[900]!;
      case MessageState.info:
        return Colors.indigo[900]!;
      case MessageState.warning:
        return Colors.deepOrange[900]!;
    }
  }


}
