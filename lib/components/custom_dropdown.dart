import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:oneklik/constants/oneklik_colors.dart';

class CustomDropdown<T> extends StatelessWidget {
  final String label;
  final String hint;
  final List<T> items;
  final T? selectedValue;
  final ValueChanged<T?>? onChanged;
  final String Function(T)? itemToString;
  final bool isRequired;
  final bool isEnabled;
  final bool showSearchHint;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Color? borderColor;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? hintColor;
  final double? width;
  final double? height;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? labelStyle;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? errorStyle;
  final bool showClearButton;
  final VoidCallback? onClear;
  final bool showLoading;
  final String? loadingText;
  final bool showErrorIcon;
  final bool showSuccessIcon;
  final bool isSearchable;
  final String? searchHint;
  final Function(String)? onSearchChanged;
  final List<T> Function(String)? filterItems;

  const CustomDropdown({
    Key? key,
    required this.label,
    required this.hint,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.itemToString,
    this.isRequired = false,
    this.isEnabled = true,
    this.showSearchHint = false,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.borderColor,
    this.backgroundColor,
    this.textColor,
    this.hintColor,
    this.width,
    this.height,
    this.borderRadius = 4.0,
    this.padding,
    this.labelStyle,
    this.textStyle,
    this.hintStyle,
    this.errorStyle,
    this.showClearButton = false,
    this.onClear,
    this.showLoading = false,
    this.loadingText,
    this.showErrorIcon = false,
    this.showSuccessIcon = false,
    this.isSearchable = false,
    this.searchHint,
    this.onSearchChanged,
    this.filterItems,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        Row(
          children: [
            Text(
              label,
              style: (labelStyle ?? const TextStyle()).copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            if (isRequired)
              Text(
                ' *',
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
        SizedBox(height: 8.h),
        
        // Dropdown Container - Updated to match the design
        Container(
          width: width ?? ScreenUtil().screenWidth,
          height: height ?? 70.h,
          decoration: BoxDecoration(
            color: backgroundColor ?? Colors.white,
            border: Border.all(
              color: _getBorderColor(context),
              width: 1.0,
            ),
            borderRadius: BorderRadius.circular(4.r),
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: isEnabled && !showLoading ? _showDropdownDialog : null,
              borderRadius: BorderRadius.circular(4.r),
              child: Padding(
                padding: padding ?? EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                child: Row(
                  children: [
                    // Prefix Icon
                    if (prefixIcon != null) ...[
                      prefixIcon!,
                      SizedBox(width: 8.w),
                    ],
                    
                    // Selected Value or Hint Text
                    Expanded(
                      child: _buildDisplayText(context),
                    ),
                    
                    // Suffix Icon or Default Dropdown Icon - Updated to match design
                    if (suffixIcon != null)
                      suffixIcon!
                    else if (showLoading)
                      SizedBox(
                        width: 16.sp,
                        height: 16.sp,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            OneclickColors.darkBlue,
                          ),
                        ),
                      )
                    else if (showErrorIcon)
                      Icon(
                        Icons.error,
                        color: Colors.red,
                        size: 20.sp,
                      )
                    else if (showSuccessIcon)
                      Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 20.sp,
                      )
                    else
                      Icon(
                        Icons.keyboard_arrow_down, // Changed to upward arrow to match design
                        color: Colors.grey.shade600,
                        size: 20.sp,
                      ),
                    
                    // Clear Button
                    if (showClearButton && selectedValue != null && isEnabled) ...[
                      SizedBox(width: 8.w),
                      GestureDetector(
                        onTap: onClear,
                        child: Icon(
                          Icons.clear,
                          color: Colors.grey.shade600,
                          size: 18.sp,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
        
        // Search Hint
        if (showSearchHint)
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: Text(
              'Masukkan kata kunci untuk melakukan pencarian',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12.sp,
              ),
            ),
          ),
        
        // Error Text
        if (errorText != null && errorText!.isNotEmpty)
          Padding(
            padding: EdgeInsets.only(top: 4.h),
            child: Text(
              errorText!,
              style: (errorStyle ?? const TextStyle()).copyWith(
                color: Colors.red,
                fontSize: 12.sp,
              ),
            ),
          ),
      ],
    );
  }

  Color _getBorderColor(BuildContext context) {
    if (errorText != null && errorText!.isNotEmpty) {
      return Colors.red.shade300;
    }
    if (showSuccessIcon) {
      return Colors.green.shade300;
    }
    return borderColor ?? Colors.grey.shade300; // Updated to light blue to match design
  }

  Widget _buildDisplayText(BuildContext context) {
    if (showLoading) {
      return Text(
        loadingText ?? 'Loading...',
        style: (hintStyle ?? const TextStyle()).copyWith(
          color: Colors.grey.shade500,
          fontSize: 14.sp,
        ),
      );
    }

    if (selectedValue == null) {
      return Text(
        hint,
        style: (hintStyle ?? const TextStyle()).copyWith(
          color: hintColor ?? Colors.grey.shade500,
          fontSize: 14.sp,
        ),
      );
    }

    final displayText = itemToString?.call(selectedValue!) ?? selectedValue.toString();
    
    return Text(
      displayText,
      style: (textStyle ?? const TextStyle()).copyWith(
        color: textColor ?? Colors.black,
        fontSize: 14.sp,
      ),
      overflow: TextOverflow.ellipsis,
    );
  }

  void _showDropdownDialog() {
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return _DropdownDialog<T>(
          label: label,
          items: items,
          selectedValue: selectedValue,
          onChanged: onChanged,
          itemToString: itemToString,
          isSearchable: isSearchable,
          searchHint: searchHint,
          onSearchChanged: onSearchChanged,
          filterItems: filterItems,
        );
      },
    );
  }
}

class _DropdownDialog<T> extends StatefulWidget {
  final String? label;
  final List<T> items;
  final T? selectedValue;
  final ValueChanged<T?>? onChanged;
  final String Function(T)? itemToString;
  final bool isSearchable;
  final String? searchHint;
  final Function(String)? onSearchChanged;
  final List<T> Function(String)? filterItems;

  const _DropdownDialog({
    Key? key,
    this.label,
    required this.items,
    this.selectedValue,
    this.onChanged,
    this.itemToString,
    this.isSearchable = false,
    this.searchHint,
    this.onSearchChanged,
    this.filterItems,
  }) : super(key: key);

  @override
  State<_DropdownDialog<T>> createState() => _DropdownDialogState<T>();
}

class _DropdownDialogState<T> extends State<_DropdownDialog<T>> {
  List<T> filteredItems = [];
  String searchQuery = '';
  final TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredItems = widget.items;
    if (widget.selectedValue != null) {
      final selectedText = widget.itemToString?.call(widget.selectedValue!) ?? 
                         widget.selectedValue.toString();
      searchController.text = selectedText;
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _filterItems(String query) {
    setState(() {
      searchQuery = query;
      if (widget.filterItems != null) {
        filteredItems = widget.filterItems!(query);
      } else {
        filteredItems = widget.items.where((item) {
          final itemText = widget.itemToString?.call(item) ?? item.toString();
          return itemText.toLowerCase().contains(query.toLowerCase());
        }).toList();
      }
    });
    
    widget.onSearchChanged?.call(query);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Container(
        constraints: BoxConstraints(
          maxHeight: 0.6 * ScreenUtil().screenHeight,
          maxWidth: 0.9 * ScreenUtil().screenWidth,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Search Field (if searchable)
            if (widget.isSearchable)
              Padding(
                padding: EdgeInsets.all(16.w),
                child: TextField(
                  controller: searchController,
                  decoration: InputDecoration(
                    hintText: widget.searchHint ?? 'Cari...',
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                  ),
                  onChanged: _filterItems,
                ),
              ),
            
            // Items List - Updated to match design
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: filteredItems.length,
                itemBuilder: (context, index) {
                  final item = filteredItems[index];
                  final isSelected = item == widget.selectedValue;
                  
                  return Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.shade200,
                          width: 0.5,
                        ),
                      ),
                    ),
                    child: ListTile(
                      title: Text(
                        widget.itemToString?.call(item) ?? item.toString(),
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          color: isSelected ? OneclickColors.darkBlue : Colors.black87,
                        ),
                      ),
                      onTap: () {
                        widget.onChanged?.call(item);
                        Navigator.of(context).pop();
                      },
                    ),
                  );
                },
              ),
            ),
            
            // Empty State
            if (filteredItems.isEmpty)
              Padding(
                padding: EdgeInsets.all(32.w),
                child: Column(
                  children: [
                    Icon(
                      Icons.search_off,
                      size: 48.sp,
                      color: Colors.grey.shade400,
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'Tidak ada hasil ditemukan',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
