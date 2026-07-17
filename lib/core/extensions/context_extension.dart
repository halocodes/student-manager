import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  /// Theme
  ThemeData get theme => Theme.of(this);

  /// Color Scheme
  ColorScheme get color => Theme.of(this).colorScheme;

  /// Text Theme
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Screen Size
  Size get size => MediaQuery.sizeOf(this);

  double get width => MediaQuery.sizeOf(this).width;

  double get height => MediaQuery.sizeOf(this).height;

  /// Navigation
  void pop<T extends Object?>([T? result]) {
    Navigator.of(this).pop(result);
  }

  Future<T?> push<T>(Widget page) {
    return Navigator.of(this).push(
      MaterialPageRoute(
        builder: (_) => page,
      ),
    );
  }

  Future<T?> pushReplacement<T>(Widget page) {
    return Navigator.of(this).pushReplacement(
      MaterialPageRoute(
        builder: (_) => page,
      ),
    );
  }

  Future<T?> pushAndRemoveUntil<T>(Widget page) {
    return Navigator.of(this).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => page,
        ),
      (route) => false,
    );
  }

  /// Keyboard
  void hideKeyboard() {
    FocusScope.of(this).unfocus();
  }

  /// Snackbar
  void showSnackBar(String message) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }
}

