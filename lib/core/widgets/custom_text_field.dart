import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController? controller;
  final Widget? suffix;
  final TextInputType? inputType;
  final bool obscureText;
  final String? hint;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefix;
  final Function(String)? onChanged;
  final int? maxLines;
  final String? initialValue;
  final bool readOnly;
  final Color? fillColor;
  final String? label;
  final bool needBorder;
  final double? borderRadius;

  AppTextField({
    super.key,
    this.controller,
    this.suffix,
    this.inputType = TextInputType.text,
    this.obscureText = false,
    this.hint,
    this.validator,
    this.focusNode,
    this.inputFormatters,
    this.prefix,
    this.onChanged,
    this.maxLines,
    this.initialValue,
    this.readOnly = false,
    this.fillColor,
    this.label,
    this.needBorder = true,
    this.borderRadius,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool isPasswordVisible = false;

  @override
  void initState() {
    super.initState();
    isPasswordVisible =
        !widget.obscureText; // Set initial state based on obscureText
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: TextFormField(
        cursorErrorColor: AppColors.error,
        readOnly: widget.readOnly,
        initialValue: widget.initialValue,
        maxLines: widget.maxLines ?? 1,
        cursorColor: AppColors.primary,
        onChanged: widget.onChanged,
        inputFormatters: widget.inputFormatters ?? [],
        focusNode: widget.focusNode,
        validator: widget.validator,
        controller: widget.controller,
        keyboardType: widget.inputType,
        obscureText: widget.obscureText ? !isPasswordVisible : false,
        decoration: InputDecoration(
          label: widget.label != null ? Text(widget.label!) : null,
          hintText: widget.hint,
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.onTertiary,
            fontWeight: FontWeight.bold,
            fontSize: 14.sp,
          ),
          prefixIcon: widget.prefix,
          filled: true,
          fillColor:
              widget.fillColor ?? Theme.of(context).colorScheme.onPrimary,
          suffixIcon:
              widget.obscureText
                  ? IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordVisible = !isPasswordVisible;
                      });
                    },
                    icon: Icon(
                      isPasswordVisible
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: Theme.of(context).colorScheme.onTertiary,
                    ),
                  )
                  : widget.suffix,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 10,
            vertical: (widget.maxLines ?? 1) > 1 ? 10 : 0,
          ),
          focusedBorder:
              widget.needBorder == true
                  ? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(
                      widget.borderRadius ?? 12,
                    ),
                    borderSide: const BorderSide(
                      width: 1,
                      color: AppColors.primary,
                    ),
                  )
                  : null,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
            borderSide:
                widget.needBorder == true
                    ? BorderSide(width: 1, color: AppColors.black)
                    : BorderSide.none,
          ),

          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
            borderSide: const BorderSide(width: 1, color: AppColors.error),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 12),
            borderSide: const BorderSide(width: 1, color: AppColors.error),
          ),
        ),
        style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
      ),
    );
  }
}
