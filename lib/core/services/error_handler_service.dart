import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum ErrorType {
  network,
  validation,
  authentication,
  permission,
  general,
  unknown
}

class AppError {
  final String message;
  final String? code;
  final ErrorType type;
  final dynamic originalError;
  final StackTrace? stackTrace;
  final DateTime timestamp;

  AppError({
    required this.message,
    this.code,
    required this.type,
    this.originalError,
    this.stackTrace,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  @override
  String toString() {
    return 'AppError: $message (Type: $type, Code: $code)';
  }
}

class ErrorHandlerService extends GetxService {
  // Callback for logging errors to external services
  Function(AppError error)? _onLogError;

  @override
  Future<void> onInit() async {
    super.onInit();
    _setupGlobalErrorHandling();
    developer.log('ErrorHandlerService initialized', name: 'GetX');
  }

  /// Initialize with optional external logging callback
  void initialize({
    Function(AppError error)? onLogError,
  }) {
    _onLogError = onLogError;
  }

  /// Handle any error and convert it to AppError
  AppError handleError(
      dynamic error, {
        StackTrace? stackTrace,
        String? context,
        bool showToUser = true,
        bool logError = true,
      }) {
    final appError = _convertToAppError(error, stackTrace, context);

    if (logError) {
      _logError(appError);
    }

    if (showToUser) {
      _showErrorToUser(appError);
    }

    return appError;
  }

  /// Convert various error types to AppError
  AppError _convertToAppError(dynamic error, StackTrace? stackTrace, String? context) {
    if (error is AppError) {
      return error;
    }

    String message;
    String? code;
    ErrorType type;

    if (error is Exception) {
      final errorString = error.toString();

      // Network errors
      if (errorString.contains('SocketException') ||
          errorString.contains('TimeoutException') ||
          errorString.contains('ClientException')) {
        message = _getNetworkErrorMessage(errorString);
        type = ErrorType.network;
        code = 'NETWORK_ERROR';
      }
      // HTTP errors
      else if (errorString.contains('HttpException')) {
        message = 'Server error occurred. Please try again.';
        type = ErrorType.network;
        code = 'HTTP_ERROR';
      }
      // Format errors
      else if (errorString.contains('FormatException')) {
        message = 'Invalid data format received.';
        type = ErrorType.validation;
        code = 'FORMAT_ERROR';
      }
      // General exception
      else {
        message = _getGenericErrorMessage(errorString);
        type = ErrorType.general;
        code = 'GENERAL_ERROR';
      }
    } else if (error is Error) {
      message = 'An unexpected error occurred.';
      type = ErrorType.unknown;
      code = 'RUNTIME_ERROR';
    } else {
      message = error?.toString() ?? 'An unknown error occurred.';
      type = ErrorType.unknown;
      code = 'UNKNOWN_ERROR';
    }

    if (context != null) {
      message = '$context: $message';
    }

    return AppError(
      message: message,
      code: code,
      type: type,
      originalError: error,
      stackTrace: stackTrace,
    );
  }

  String _getNetworkErrorMessage(String errorString) {
    if (errorString.contains('SocketException')) {
      return 'No internet connection. Please check your network.';
    } else if (errorString.contains('TimeoutException')) {
      return 'Request timed out. Please try again.';
    } else {
      return 'Network error occurred. Please try again.';
    }
  }

  String _getGenericErrorMessage(String errorString) {
    // Clean up common exception formats
    if (errorString.startsWith('Exception: ')) {
      return errorString.substring(11);
    }
    return errorString;
  }

  void _logError(AppError error) {
    // Log to console in debug mode
    if (kDebugMode) {
      developer.log(
        'Error: ${error.message}',
        name: 'ErrorHandler',
        error: error.originalError,
        stackTrace: error.stackTrace,
      );
    }

    // Call external logging service if provided
    _onLogError?.call(error);
  }

  void _showErrorToUser(AppError error) {
    final userMessage = _getUserFriendlyMessage(error);
    _showSnackbar(userMessage, error.type);
  }

  String _getUserFriendlyMessage(AppError error) {
    switch (error.type) {
      case ErrorType.network:
        return error.message;
      case ErrorType.validation:
        return error.message;
      case ErrorType.authentication:
        return 'Authentication failed. Please login again.';
      case ErrorType.permission:
        return 'You don\'t have permission to perform this action.';
      case ErrorType.general:
        return error.message;
      case ErrorType.unknown:
        return 'Something went wrong. Please try again.';
    }
  }

  void _showSnackbar(String message, ErrorType type) {
    Get.snackbar(
      _getErrorTitle(type),
      message,
      backgroundColor: _getErrorColor(type),
      colorText: Colors.white,
      icon: Icon(
        _getErrorIcon(type),
        color: Colors.white,
      ),
      snackPosition: SnackPosition.TOP,
      duration: Duration(seconds: 4),
      margin: EdgeInsets.all(16),
      borderRadius: 8,
      isDismissible: true,
      dismissDirection: DismissDirection.horizontal,
    );
  }

  String _getErrorTitle(ErrorType type) {
    switch (type) {
      case ErrorType.network:
        return 'Connection Error';
      case ErrorType.validation:
        return 'Validation Error';
      case ErrorType.authentication:
        return 'Authentication Error';
      case ErrorType.permission:
        return 'Permission Error';
      case ErrorType.general:
        return 'Error';
      case ErrorType.unknown:
        return 'Unexpected Error';
    }
  }

  Color _getErrorColor(ErrorType type) {
    switch (type) {
      case ErrorType.network:
        return Colors.orange;
      case ErrorType.validation:
        return Colors.amber.shade700;
      case ErrorType.authentication:
      case ErrorType.permission:
        return Colors.red;
      case ErrorType.general:
      case ErrorType.unknown:
        return Colors.red.shade700;
    }
  }

  IconData _getErrorIcon(ErrorType type) {
    switch (type) {
      case ErrorType.network:
        return Icons.wifi_off;
      case ErrorType.validation:
        return Icons.warning;
      case ErrorType.authentication:
        return Icons.lock;
      case ErrorType.permission:
        return Icons.block;
      case ErrorType.general:
      case ErrorType.unknown:
        return Icons.error;
    }
  }

  void _setupGlobalErrorHandling() {
    // Handle Flutter framework errors
    FlutterError.onError = (FlutterErrorDetails details) {
      handleError(
        details.exception,
        stackTrace: details.stack,
        context: 'Flutter Framework Error',
        showToUser: false, // Framework errors usually shouldn't be shown to users
      );
    };

    // Handle errors outside of Flutter framework
    PlatformDispatcher.instance.onError = (error, stack) {
      handleError(
        error,
        stackTrace: stack,
        context: 'Platform Error',
        showToUser: false,
      );
      return true;
    };
  }

  /// Handle async operations with automatic error handling
  Future<T?> handleAsync<T>(
      Future<T> Function() operation, {
        String? context,
        bool showToUser = true,
        bool logError = true,
        T? fallbackValue,
      }) async {
    try {
      return await operation();
    } catch (error, stackTrace) {
      handleError(
        error,
        stackTrace: stackTrace,
        context: context,
        showToUser: showToUser,
        logError: logError,
      );
      return fallbackValue;
    }
  }

  /// Create specific error types
  static AppError networkError(String message, {String? code}) {
    return AppError(
      message: message,
      code: code ?? 'NETWORK_ERROR',
      type: ErrorType.network,
    );
  }

  static AppError validationError(String message, {String? code}) {
    return AppError(
      message: message,
      code: code ?? 'VALIDATION_ERROR',
      type: ErrorType.validation,
    );
  }

  static AppError authenticationError(String message, {String? code}) {
    return AppError(
      message: message,
      code: code ?? 'AUTH_ERROR',
      type: ErrorType.authentication,
    );
  }

  static AppError permissionError(String message, {String? code}) {
    return AppError(
      message: message,
      code: code ?? 'PERMISSION_ERROR',
      type: ErrorType.permission,
    );
  }
}