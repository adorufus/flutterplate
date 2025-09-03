import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:oneklik/utils/validation/phone_number_validator.dart';

class PhoneNumberInputField extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? initialValue;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final bool isRequired;
  final bool validateIndonesianFormat;

  const PhoneNumberInputField({
    Key? key,
    this.label,
    this.hint,
    this.initialValue,
    this.onChanged,
    this.onSubmitted,
    this.isRequired = false,
    this.validateIndonesianFormat = false,
  }) : super(key: key);

  @override
  State<PhoneNumberInputField> createState() => _PhoneNumberInputFieldState();
}

class _PhoneNumberInputFieldState extends State<PhoneNumberInputField> {
  final TextEditingController _controller = TextEditingController();
  String? _errorText;
  bool _isValid = true;

  @override
  void initState() {
    super.initState();
    if (widget.initialValue != null) {
      _controller.text = widget.initialValue!;
      _validateInput(_controller.text);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _validateInput(String value) {
    setState(() {
      if (value.isEmpty) {
        if (widget.isRequired) {
          _errorText = 'Phone number is required';
          _isValid = false;
        } else {
          _errorText = null;
          _isValid = true;
        }
      } else if (!PhoneNumberValidator.isNumericOnly(value)) {
        _errorText = 'Phone number must contain only numbers';
        _isValid = false;
      } else if (widget.validateIndonesianFormat && !PhoneNumberValidator.isValidIndonesianPhoneNumber(value)) {
        _errorText = 'Please enter a valid Indonesian phone number';
        _isValid = false;
      } else if (!widget.validateIndonesianFormat && !PhoneNumberValidator.isValidPhoneNumber(value)) {
        _errorText = 'Please enter a valid phone number';
        _isValid = false;
      } else {
        _errorText = null;
        _isValid = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          controller: _controller,
          keyboardType: TextInputType.phone,
          inputFormatters: [
            PhoneNumberValidator.getNumericOnlyFormatter(),
          ],
          decoration: InputDecoration(
            labelText: widget.label ?? 'Phone Number',
            hintText: widget.hint ?? 'Enter phone number',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            errorText: _errorText,
            prefixIcon: Icon(Icons.phone),
            suffixIcon: _isValid && _controller.text.isNotEmpty
                ? Icon(Icons.check_circle, color: Colors.green)
                : null,
          ),
          onChanged: (value) {
            _validateInput(value);
            widget.onChanged?.call(value);
          },
          onFieldSubmitted: (value) {
            widget.onSubmitted?.call(value);
          },
        ),
        if (widget.validateIndonesianFormat)
          Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              'Format: 08xxxxxxxxxx or +628xxxxxxxxxx',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ),
      ],
    );
  }
}

/// Example usage widget
class PhoneNumberValidationExample extends StatefulWidget {
  const PhoneNumberValidationExample({Key? key}) : super(key: key);

  @override
  State<PhoneNumberValidationExample> createState() => _PhoneNumberValidationExampleState();
}

class _PhoneNumberValidationExampleState extends State<PhoneNumberValidationExample> {
  String _phoneNumber = '';
  String _validationResult = '';

  void _validatePhoneNumber(String value) {
    setState(() {
      _phoneNumber = value;
      
      if (value.isEmpty) {
        _validationResult = 'Please enter a phone number';
      } else if (!PhoneNumberValidator.isNumericOnly(value)) {
        _validationResult = '❌ Phone number must contain only numbers';
      } else if (!PhoneNumberValidator.isValidIndonesianPhoneNumber(value)) {
        _validationResult = '❌ Invalid Indonesian phone number format';
      } else {
        _validationResult = '✅ Valid phone number: ${PhoneNumberValidator.formatIndonesianPhoneNumber(value)}';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Phone Number Validation'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Phone Number Validation Example',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            
            // Custom phone number input field
            PhoneNumberInputField(
              label: 'Indonesian Phone Number',
              hint: '08xxxxxxxxxx',
              validateIndonesianFormat: true,
              isRequired: true,
              onChanged: _validatePhoneNumber,
            ),
            
            SizedBox(height: 20),
            
            // Validation result
            if (_validationResult.isNotEmpty)
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _validationResult.contains('✅') ? Colors.green[50] : Colors.red[50],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _validationResult.contains('✅') ? Colors.green : Colors.red,
                  ),
                ),
                child: Text(
                  _validationResult,
                  style: TextStyle(
                    color: _validationResult.contains('✅') ? Colors.green[800] : Colors.red[800],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            
            SizedBox(height: 30),
            
            Text(
              'Validation Methods:',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            
            // Example validations
            _buildValidationExample('08123456789', 'Basic validation'),
            _buildValidationExample('081234567890', 'Length validation'),
            _buildValidationExample('0812345678', 'Too short'),
            _buildValidationExample('081234567890123', 'Too long'),
            _buildValidationExample('0812345678a', 'Contains letters'),
            _buildValidationExample('+628123456789', 'International format'),
          ],
        ),
      ),
    );
  }

  Widget _buildValidationExample(String phoneNumber, String description) {
    bool isValid = PhoneNumberValidator.isValidIndonesianPhoneNumber(phoneNumber);
    String formatted = PhoneNumberValidator.formatIndonesianPhoneNumber(phoneNumber);
    
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(
            isValid ? Icons.check_circle : Icons.cancel,
            color: isValid ? Colors.green : Colors.red,
            size: 16,
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              '$description: $phoneNumber → $formatted',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }
}
