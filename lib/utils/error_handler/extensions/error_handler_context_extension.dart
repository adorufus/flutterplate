import 'package:flutter/material.dart';
import 'package:oneklik/core/services/error_handler_service.dart';

extension ErrorHandlerExtension on BuildContext {
  void showError(String message, {ErrorType type = ErrorType.general}) {
    ScaffoldMessenger.of(this).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: _getErrorColor(type),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'Dismiss',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(this).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  Color _getErrorColor(ErrorType type) {
    switch (type) {
      case ErrorType.network:
        return Colors.orange;
      case ErrorType.validation:
        return Colors.amber;
      case ErrorType.authentication:
      case ErrorType.permission:
        return Colors.red;
      case ErrorType.general:
      case ErrorType.unknown:
        return Colors.red.shade700;
    }
  }
}