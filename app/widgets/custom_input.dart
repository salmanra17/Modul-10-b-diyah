import 'package:flutter/material.dart';
import 'package:flutter_crud_api/app/utils/app_color.dart';

class CustomInput extends StatefulWidget {
  final TextEditingController controller;
  final String label;
  final String hint;
  final bool disabled;
  final EdgeInsetsGeometry margin;
  final bool obsecureText;

  CustomInput({
    required this.controller,
    required this.label,
    required this.hint,
    this.disabled = false,
    this.margin = const EdgeInsets.only(bottom: 16),
    this.obsecureText = false,
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(left: 14, right: 14, top: 4),
      margin: widget.margin,
      decoration: BoxDecoration(
        color: widget.disabled ? AppColor.primaryExtraSoft : Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(width: 1, color: AppColor.secondaryExtraSoft),
      ),
      child: TextField(
        readOnly: widget.disabled,
        obscureText: widget.obsecureText,
        style: TextStyle(fontSize: 14),
        controller: widget.controller,
        decoration: InputDecoration(
          label: Text(widget.label,
              style:
                  TextStyle(color: AppColor.secondarySoft, fontSize: 14)),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: InputBorder.none,
          hintText: widget.hint,
          hintStyle: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColor.secondarySoft),
        ),
      ),
    );
  }
}