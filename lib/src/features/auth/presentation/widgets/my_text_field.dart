import 'package:flutter/material.dart';

class MyTextField extends StatefulWidget {
  final String label;
  final bool isPassword;
  final TextEditingController controller;
  final FormFieldValidator<String> validator;

  const MyTextField({
    super.key,
    required this.label,
    required this.isPassword,
    required this.controller,
    required this.validator,
  });

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  final FocusNode _focusNode = FocusNode();
  String? errorText;
  bool isValid = false;
  bool _obscureText = true;

  Color get _currentColor {
    if (errorText != null) return Colors.red;
    if (isValid) return Colors.green;
    return _focusNode.hasFocus ? Colors.blue : Colors.grey;
  }

  void _validate(String value) {
    errorText = widget.validator(value);
    isValid = errorText == null;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        _validate(widget.controller.text);
      } else {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      focusNode: _focusNode,
      obscureText: widget.isPassword ? _obscureText : false,
      decoration: InputDecoration(
        labelText: widget.label,
        labelStyle: TextStyle(color: _currentColor),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _currentColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
          borderSide: BorderSide(color: _currentColor, width: 2.0),
        ),
        errorText: errorText,
        suffixIcon:
            widget.isPassword
                ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: _currentColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
                : null,
      ),
      onChanged: _validate,
      validator: widget.validator,
    );
  }
}
