import 'package:flutter/material.dart';

class KudumTextField extends StatefulWidget {
  final String placeholder;
  final String? errorText;
  final TextEditingController controller;
  final TextInputType inputType;
  final void Function(dynamic value)? onChanged;
  final void Function()? onTap;
  final bool isObscure;
  final bool? enabled;
  final Widget? prefixIcon;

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
    this.onTap,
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
        enabled: widget.enabled,
        decoration: InputDecoration(
          errorText: widget.errorText,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.isObscure
              ? IconButton(
                  color: Colors.grey,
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
          hintStyle: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.normal,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(
              color: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
