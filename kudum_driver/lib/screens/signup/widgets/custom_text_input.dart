import 'package:flutter/material.dart';

class CustomTextInput extends StatefulWidget {
  final bool obscure;
  final String placeholder;
  final TextEditingController controller;
  final TextInputType inputType;
  final void Function(dynamic value)? onChanged;

  const CustomTextInput({
    super.key,
    required this.obscure,
    required this.placeholder,
    required this.controller,
    this.inputType = TextInputType.text,
    this.onChanged,
  });

  @override
  _CustomTextInputState createState() => _CustomTextInputState();
}

class _CustomTextInputState extends State<CustomTextInput> {
  bool _isObscured = true;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscure;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: TextField(
        controller: widget.controller,
        onChanged: widget.onChanged,
        keyboardType: widget.inputType,
        obscureText: widget.obscure ? _isObscured : false,
        decoration: InputDecoration(
          hintText: widget.placeholder,
          hintStyle: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.normal,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12.0), borderSide: const BorderSide(color: Colors.grey)),
          suffixIcon: widget.obscure
              ? IconButton(
                  color: Colors.grey,
                  icon: Icon(
                    _isObscured ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      _isObscured = !_isObscured;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
