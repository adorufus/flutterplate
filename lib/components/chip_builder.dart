import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/oneklik_colors.dart';

class ChipBuilder extends StatelessWidget {
  final String label;
  final bool selected;

  const ChipBuilder({super.key, required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    return Chip(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
      label: Text(label),
      backgroundColor: selected ? OneclickColors.darkBlue : Colors.grey[200],
      labelStyle: TextStyle(color: selected ? Colors.white : Colors.black),
    );
  }
}
