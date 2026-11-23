import 'package:flutter/material.dart';

enum SnackbarColor { success, warning, erorr }

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> showMySnackbar({
  required BuildContext context,
  required String text,
  required SnackbarColor color,
}) {
  return ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(text),
      backgroundColor: color == SnackbarColor.success
          ? Colors.green
          : color == SnackbarColor.warning
          ? Colors.amber
          : Colors.red,
    ),
  );
}
