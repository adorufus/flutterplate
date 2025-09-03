import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum NipNrpState {
  defaultState,
  validState,
  invalidState,
}

class NipNrpInputField extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final NipNrpState state;
  final VoidCallback? onCheckPressed;
  final String? errorMessage;
  final String? successMessage;
  final bool isLoading;

  const NipNrpInputField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.state,
    this.onCheckPressed,
    this.errorMessage,
    this.successMessage,
    this.isLoading = false,
  });

  @override
  State<NipNrpInputField> createState() => _NipNrpInputFieldState();
}

class _NipNrpInputFieldState extends State<NipNrpInputField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label with required asterisk
        Row(
          children: [
            Text(
              widget.label,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            Text(
              ' *',
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Colors.red,
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        
        // Input field container
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(
              color: _getBorderColor(),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              // Input field
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  child: TextField(
                    controller: widget.controller,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: widget.hint,
                      hintStyle: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 14.sp,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
              
              // Divider
              Container(
                height: 24.h,
                width: 1,
                color: Colors.grey.shade300,
              ),
              
              // Check button
              GestureDetector(
                onTap: widget.isLoading ? null : widget.onCheckPressed,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildStatusIcon(),
                      SizedBox(width: 8.w),
                      Text(
                        'Check',
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: _getCheckButtonColor(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Status message
        if (widget.state != NipNrpState.defaultState) ...[
          SizedBox(height: 8.h),
          Row(
            children: [
              Icon(
                widget.state == NipNrpState.validState
                    ? Icons.check_circle
                    : Icons.error,
                color: widget.state == NipNrpState.validState
                    ? Colors.green
                    : Colors.red,
                size: 16.sp,
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  widget.state == NipNrpState.validState
                      ? (widget.successMessage ?? 'Sudah terverifikasi SIMPEG')
                      : (widget.errorMessage ?? 'NIP/NRP tidak valid'),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: widget.state == NipNrpState.validState
                        ? Colors.green.shade700
                        : Colors.red.shade700,
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Color _getBorderColor() {
    switch (widget.state) {
      case NipNrpState.defaultState:
        return Colors.grey.shade300;
      case NipNrpState.validState:
        return Colors.green.shade300;
      case NipNrpState.invalidState:
        return Colors.red.shade300;
    }
  }

  Color _getCheckButtonColor() {
    if (widget.isLoading) {
      return Colors.grey.shade400;
    }
    
    switch (widget.state) {
      case NipNrpState.defaultState:
        return Colors.blue;
      case NipNrpState.validState:
        return Colors.green.shade600;
      case NipNrpState.invalidState:
        return Colors.red.shade600;
    }
  }

  Widget _buildStatusIcon() {
    if (widget.isLoading) {
      return SizedBox(
        width: 16.sp,
        height: 16.sp,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.grey.shade400),
        ),
      );
    }

    switch (widget.state) {
      case NipNrpState.defaultState:
        return Icon(
          Icons.check_circle_outline,
          color: Colors.grey.shade400,
          size: 16.sp,
        );
      case NipNrpState.validState:
        return Icon(
          Icons.check_circle,
          color: Colors.green,
          size: 16.sp,
        );
      case NipNrpState.invalidState:
        return Icon(
          Icons.cancel,
          color: Colors.red,
          size: 16.sp,
        );
    }
  }
}
