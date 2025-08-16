import 'package:alex2/enums/message_state.dart';
import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  void showSnackBar(
    String message, {
    MessageState? state = MessageState.info,
    VoidCallback? onPressed,
    String? actionLabel,
  }) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        duration: Duration(seconds: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        content: Padding(
          padding: EdgeInsets.only(top: 8),
          child: Text(message, style: TextStyle(color: state?.textColor)),
        ),
        backgroundColor: state?.backgroundColor,
        action: SnackBarAction(
          backgroundColor: Colors.white,
          textColor: state?.textColor,
          label: actionLabel ?? '',
          onPressed: onPressed ?? () {},
        ),
      ),
    );
  }
}
