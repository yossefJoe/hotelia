import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:hotelia/core/global_imports.dart';

import '../resources/styles_manager.dart';
import '../theme/app_colors.dart';

class CustomSmallDropdown extends StatefulWidget {
  const CustomSmallDropdown({
    super.key,
    required this.items,
    this.onChanged,
    this.value,
    this.hint,
    this.height,
  });

  final List<Map<String, dynamic>> items;
  final Function(String?)? onChanged;
  final String? value;
  final String? hint;
  final double? height;

  @override
  State<CustomSmallDropdown> createState() => _CustomSmallDropdownState();
}

class _CustomSmallDropdownState extends State<CustomSmallDropdown> {
  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isExpanded: true,
        hint: AppText(
          text: widget.hint ?? 'Select item',
          style: AppsStyles.s12Regular,
        ),
        items:
            widget.items.map((item) {
              return DropdownMenuItem<String>(
                value: item['value'],
                child: AppText(
                  text: item['title'],
                  style: AppsStyles.s14Regular.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              );
            }).toList(),
        value: widget.value,
        onChanged: widget.onChanged,
        buttonStyleData: ButtonStyleData(
          height: widget.height ?? 40.h,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Theme.of(context).colorScheme.onPrimary,
            border: Border.all(
              color: Theme.of(context).colorScheme.onPrimaryFixed,
            ),
          ),
          elevation: 7,
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: 200,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        iconStyleData: const IconStyleData(
          icon: Icon(Icons.keyboard_arrow_down_rounded),
          iconSize: 20,
        ),
        menuItemStyleData: MenuItemStyleData(
          height: 40.h,
          padding: EdgeInsets.symmetric(horizontal: 12),
        ),
      ),
    );
  }
}
