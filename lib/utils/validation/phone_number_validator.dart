import 'package:flutter/services.dart';

class PhoneNumberValidator {
  /// Validates if the input contains only numbers
  static bool isNumericOnly(String value) {
    return RegExp(r'^[0-9]+$').hasMatch(value);
  }

  /// Validates if the input is a valid phone number format
  /// Accepts numbers only, with optional length validation
  static bool isValidPhoneNumber(String value, {int minLength = 8, int maxLength = 15}) {
    if (value.isEmpty) return false;
    
    // Check if contains only numbers
    if (!isNumericOnly(value)) return false;
    
    // Check length constraints
    if (value.length < minLength || value.length > maxLength) return false;
    
    return true;
  }

  /// Formats phone number input to only allow numbers
  /// Use this in TextInputFormatter
  static TextInputFormatter getNumericOnlyFormatter() {
    return FilteringTextInputFormatter.digitsOnly;
  }

  /// Validates phone number with specific country code requirements
  /// For Indonesian phone numbers (starting with 08 or +62)
  static bool isValidIndonesianPhoneNumber(String value) {
    if (value.isEmpty) return false;
    
    // Remove any non-digit characters for validation
    String cleanValue = value.replaceAll(RegExp(r'[^0-9]'), '');
    
    // Check if contains only numbers
    if (!isNumericOnly(cleanValue)) return false;
    
    // Indonesian mobile number validation
    // Should start with 08 (local format) or 628 (international format)
    if (cleanValue.startsWith('08')) {
      return cleanValue.length >= 10 && cleanValue.length <= 13;
    } else if (cleanValue.startsWith('628')) {
      return cleanValue.length >= 11 && cleanValue.length <= 14;
    }
    
    return false;
  }

  /// Validates phone number based on country code
  /// Supports common country codes with their respective validation rules
  static bool isValidPhoneNumberForCountry(String value, String countryCode) {
    if (value.isEmpty) return false;
    
    // Remove any non-digit characters for validation
    String cleanValue = value.replaceAll(RegExp(r'[^0-9]'), '');
    
    // Check if contains only numbers
    if (!isNumericOnly(cleanValue)) return false;
    
    switch (countryCode) {
      case '+62': // Indonesia
        if (cleanValue.startsWith('08')) {
          return cleanValue.length >= 10 && cleanValue.length <= 13;
        } else if (cleanValue.startsWith('628')) {
          return cleanValue.length >= 11 && cleanValue.length <= 14;
        }
        return false;
        
      case '+1': // USA/Canada
        return cleanValue.length == 10;
        
      case '+44': // UK
        return cleanValue.length >= 10 && cleanValue.length <= 11;
        
      case '+61': // Australia
        return cleanValue.length >= 9 && cleanValue.length <= 10;
        
      case '+65': // Singapore
        return cleanValue.length == 8;
        
      case '+60': // Malaysia
        return cleanValue.length >= 9 && cleanValue.length <= 10;
        
      case '+66': // Thailand
        return cleanValue.length >= 9 && cleanValue.length <= 10;
        
      case '+84': // Vietnam
        return cleanValue.length >= 9 && cleanValue.length <= 10;
        
      case '+86': // China
        return cleanValue.length == 11;
        
      case '+81': // Japan
        return cleanValue.length >= 10 && cleanValue.length <= 11;
        
      case '+82': // South Korea
        return cleanValue.length >= 10 && cleanValue.length <= 11;
        
      default:
        // For other country codes, use general validation
        return cleanValue.length >= 8 && cleanValue.length <= 15;
    }
  }

  /// Gets the expected format hint for a specific country code
  static String getFormatHintForCountry(String countryCode) {
    switch (countryCode) {
      case '+62': // Indonesia
        return '08xxxxxxxxxx (10-13 digit)';
      case '+1': // USA/Canada
        return 'xxxxxxxxxx (10 digit)';
      case '+44': // UK
        return 'xxxxxxxxxx (10-11 digit)';
      case '+61': // Australia
        return 'xxxxxxxxx (9-10 digit)';
      case '+65': // Singapore
        return 'xxxxxxxx (8 digit)';
      case '+60': // Malaysia
        return 'xxxxxxxxx (9-10 digit)';
      case '+66': // Thailand
        return 'xxxxxxxxx (9-10 digit)';
      case '+84': // Vietnam
        return 'xxxxxxxxx (9-10 digit)';
      case '+86': // China
        return 'xxxxxxxxxxx (11 digit)';
      case '+81': // Japan
        return 'xxxxxxxxxx (10-11 digit)';
      case '+82': // South Korea
        return 'xxxxxxxxxx (10-11 digit)';
      default:
        return 'xxxxxxxxx (8-15 digit)';
    }
  }

  /// Gets error message for invalid phone number based on country code
  static String getErrorMessageForCountry(String value, String countryCode, {String? customMessage}) {
    if (value.isEmpty) {
      return customMessage ?? 'Phone number is required';
    }
    
    if (!isNumericOnly(value)) {
      return 'Phone number must contain only numbers';
    }
    
    String formatHint = getFormatHintForCountry(countryCode);
    
    if (!isValidPhoneNumberForCountry(value, countryCode)) {
      return 'Please enter a valid phone number for $countryCode ($formatHint)';
    }
    
    return customMessage ?? 'Invalid phone number format';
  }

  /// Formats Indonesian phone number to standard format
  /// Converts 08xxx to +628xxx
  static String formatIndonesianPhoneNumber(String value) {
    if (value.isEmpty) return value;
    
    // Remove any non-digit characters
    String cleanValue = value.replaceAll(RegExp(r'[^0-9]'), '');
    
    // If starts with 08, convert to +628
    if (cleanValue.startsWith('08')) {
      return '+62${cleanValue.substring(1)}';
    }
    
    // If starts with 628, add +
    if (cleanValue.startsWith('628')) {
      return '+$cleanValue';
    }
    
    return value;
  }

  /// Validates phone number with custom regex pattern
  static bool isValidWithPattern(String value, String pattern) {
    if (value.isEmpty) return false;
    return RegExp(pattern).hasMatch(value);
  }

  /// Gets error message for invalid phone number
  static String getErrorMessage(String value, {String? customMessage}) {
    if (value.isEmpty) {
      return customMessage ?? 'Phone number is required';
    }
    
    if (!isNumericOnly(value)) {
      return 'Phone number must contain only numbers';
    }
    
    if (value.length < 8) {
      return 'Phone number is too short';
    }
    
    if (value.length > 15) {
      return 'Phone number is too long';
    }
    
    return customMessage ?? 'Invalid phone number format';
  }

  /// Validates phone number in real-time as user types
  /// Returns true if the current input is valid for continuation
  static bool isValidPartialInput(String value, {int minLength = 8}) {
    if (value.isEmpty) return true;
    
    // Check if contains only numbers
    if (!isNumericOnly(value)) return false;
    
    // Allow partial input if it's shorter than minimum length
    if (value.length < minLength) return true;
    
    return true;
  }
}

/// Extension for String to add phone number validation methods
extension PhoneNumberValidationExtension on String {
  /// Check if string contains only numbers
  bool get isNumericOnly => PhoneNumberValidator.isNumericOnly(this);
  
  /// Check if string is a valid phone number
  bool get isValidPhoneNumber => PhoneNumberValidator.isValidPhoneNumber(this);
  
  /// Check if string is a valid Indonesian phone number
  bool get isValidIndonesianPhoneNumber => PhoneNumberValidator.isValidIndonesianPhoneNumber(this);
  
  /// Format Indonesian phone number
  String get formattedIndonesianPhoneNumber => PhoneNumberValidator.formatIndonesianPhoneNumber(this);
}
