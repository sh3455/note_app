import 'package:flutter/material.dart';
import '../../../../core/color/color_app.dart';

class CustomTextField extends StatelessWidget {
  CustomTextField({
    super.key,
    required this.hintText,
    required this.labelText,
    required this.controller,
    this.onTap,
    this.readOnly = false,
    this.minLines,
    this.icon,
    this.onSubmitted
  });

  final String hintText;
  final String labelText;
  final int? minLines;
  final IconData? icon;
  final TextEditingController controller;
  final VoidCallback? onTap;
  final bool readOnly;
  final Function(String)? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: AppColor.iconColor.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        onSubmitted: onSubmitted,
        readOnly: readOnly,
        onTap: onTap,
        maxLines: null,
        minLines: minLines,
        decoration: InputDecoration(
          fillColor: Color(0XFFE5D8CD),
          filled: true,
          labelText: labelText,
          alignLabelWithHint: true,
          hintText: hintText,
          suffixIcon: icon != null ? Icon(icon) : null,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
            borderSide: BorderSide(color: AppColor.iconColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.iconColor, width: 2.5),
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
    );
  }
}