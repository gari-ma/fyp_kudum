import 'package:flutter/material.dart';

class KudumTextField extends StatefulWidget {
  final bool isFromLogin;
  final String placeholder;
  final String? errorText;
  final TextEditingController controller;
  final TextInputType inputType;
  final void Function(dynamic value)? onChanged;
  final void Function()? onTap;
  final bool isObscure;
  final bool? enabled;
  final Widget? prefixIcon;
  final Widget? label;
  final FocusNode? focusNode;
  final int? maxLines;
  final Color borderColor;

  const KudumTextField({
    super.key,
    required this.placeholder,
    required this.controller,
    this.inputType = TextInputType.text,
    this.onChanged,
    this.isObscure = false,
    this.errorText,
    required this.enabled,
    required this.prefixIcon,
    this.focusNode,
    this.onTap,
    this.maxLines = 1,
    this.borderColor = Colors.grey,
    this.label,
    this.isFromLogin = false,
  });

  @override
  State<KudumTextField> createState() => _KudumTextFieldState();
}

class _KudumTextFieldState extends State<KudumTextField> {
  bool _isObscured = true;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.isObscure;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextFormField(
        onTap: widget.onTap,
        controller: widget.controller,
        onChanged: widget.onChanged,
        keyboardType: widget.inputType,
        obscureText: _isObscured,
        maxLines: widget.isObscure ? 1 : widget.maxLines,
        enabled: widget.enabled,
        focusNode: widget.focusNode,
        style: TextStyle(
            color: widget.isFromLogin ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold),
        cursorColor: widget.borderColor,
        decoration: InputDecoration(
          label: widget.label,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          errorText: widget.errorText,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.isObscure
              ? IconButton(
                  color: widget.borderColor,
                  icon: Icon(
                    _isObscured ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(
                      () {
                        _isObscured = !_isObscured;
                      },
                    );
                  },
                )
              : null,
          hintText: widget.placeholder,
          hintStyle: TextStyle(
            color: widget.borderColor == Colors.white70 ? Colors.white24: widget.borderColor,
            fontWeight: FontWeight.normal,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: widget.borderColor,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: widget.borderColor,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(
              color: widget.borderColor,
            ),
          ),
        ),
      ),
    );
  }
}
