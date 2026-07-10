import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? errorText;
  final String? helperText;
  final String? initialValue;

  final FormFieldValidator<String>? validator;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final bool autofocus;

  final double borderRadius;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? fillColor;
  final Color? textColor;
  final Color? hintColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;
  final EdgeInsetsGeometry? contentPadding;

  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? prefix;
  final Widget? suffix;
  final bool isRequired;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onEditingComplete;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onTap;

  final bool isPassword;
  final bool showCounter;
  final FocusNode? focusNode;

  const CustomTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.errorText,
    this.helperText,
    this.initialValue,
    this.validator,
    this.inputFormatters,
    this.keyboardType,
    this.textInputAction,
    this.maxLines = 1,
    this.minLines,
    this.maxLength,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.autofocus = false,
    this.borderRadius = 12,
    this.fontSize,
    this.fontWeight,
    this.fillColor,
    this.textColor,
    this.hintColor,
    this.borderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.contentPadding,
    this.prefixIcon,
    this.suffixIcon,
    this.prefix,
    this.suffix,
    this.onChanged,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.onTap,
    this.isPassword = false,
    this.showCounter = false,
    this.focusNode,
    this.isRequired = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        if (widget.labelText != null) ...[
          RichText(
            text: TextSpan(
              text: widget.labelText!,
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black87,
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
              ),
              children: [
                if (widget.isRequired)
                  const TextSpan(
                    text: " *",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 6),
        ],

        TextFormField(
          controller: widget.controller,
          initialValue: widget.initialValue,
          validator: widget.validator,
          inputFormatters: widget.inputFormatters,

          keyboardType: widget.isPassword
              ? TextInputType.visiblePassword
              : widget.keyboardType,

          textInputAction: widget.textInputAction,
          maxLines: widget.isPassword ? 1 : widget.maxLines,
          minLines: widget.minLines,
          maxLength: widget.showCounter ? widget.maxLength : null,

          obscureText: widget.isPassword ? obscure : widget.obscureText,

          readOnly: widget.readOnly,
          enabled: widget.enabled,
          autofocus: widget.autofocus,
          focusNode: widget.focusNode,
          onChanged: widget.onChanged,
          onEditingComplete: widget.onEditingComplete,
          onFieldSubmitted: widget.onFieldSubmitted,
          onTap: widget.onTap,

          style: TextStyle(
            fontSize: widget.fontSize ?? 16,
            fontWeight: widget.fontWeight ?? FontWeight.normal,
            color: widget.textColor ??
                (isDark ? Colors.white : Colors.black87),
          ),

          decoration: InputDecoration(
            hintText: widget.hintText,
            errorText: widget.errorText,
            helperText: widget.helperText,
            counterText: widget.showCounter ? null : '',

            prefixIcon: widget.prefixIcon,
            prefix: widget.prefix,
            suffix: widget.suffix,

            suffixIcon: widget.isPassword
                ? IconButton(
              onPressed: () {
                setState(() {
                  obscure = !obscure;
                });
              },
              icon: Icon(
                obscure
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: isDark
                    ? Colors.white70
                    : Colors.grey,
              ),
            )
                : widget.suffixIcon,

            filled: true,

            fillColor: widget.fillColor ??
                (isDark
                    ? Colors.grey.shade900
                    : Colors.grey[50]),

            contentPadding: widget.contentPadding ??
                const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 12,
                ),

            border: _buildBorder(
              widget.borderColor ??
                  (isDark
                      ? Colors.white24
                      : Colors.grey[300]!),
            ),

            enabledBorder: _buildBorder(
              widget.borderColor ??
                  (isDark
                      ? Colors.white24
                      : Colors.grey[300]!),
            ),

            focusedBorder: _buildBorder(
              widget.focusedBorderColor ??
                  (isDark
                      ? Colors.white54
                      : Colors.grey),
              width: 1,
            ),

            errorBorder: _buildBorder(
              widget.errorBorderColor ?? Colors.red,
            ),

            focusedErrorBorder: _buildBorder(
              widget.errorBorderColor ?? Colors.red,
            ),

            hintStyle: TextStyle(
              color: widget.hintColor ??
                  (isDark
                      ? Colors.white54
                      : Colors.grey),
            ),
          ),
        ),
      ],
    );
  }

  InputBorder _buildBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      borderSide: BorderSide(
        color: color,
        width: width,
      ),
    );
  }
}