import 'package:flutter/material.dart';

enum ZtTextFieldType { normal, email, password }

class ZTUITextField extends StatefulWidget {
  final ZtTextFieldType type;
  final String label;
  final TextEditingController? controller;
  final IconData? prefixIcon;
  final String? hint;
  final String? initialValue;
  final ValueChanged<String>? onChanged;

  const ZTUITextField({
    super.key,
    required this.type,
    required this.label,
    this.controller,
    this.prefixIcon,
    this.hint,
    this.initialValue,
    this.onChanged,
  });

  @override
  State<ZTUITextField> createState() => _ZTUITextFieldState();
}

class _ZTUITextFieldState extends State<ZTUITextField> {
  bool _obscure = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.type == ZtTextFieldType.password) _obscure = true;
  }

  String? _validate(String value) {
    if (widget.type == ZtTextFieldType.email) {
      final emailRegex = RegExp(r'^.+@.+\..+$');
      if (value.isNotEmpty && !emailRegex.hasMatch(value)) {
        return 'Invalid email';
      }
    }
    if (widget.type == ZtTextFieldType.password) {
      if (value.isNotEmpty && value.length < 6) return 'Min 6 characters';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final controller =
        widget.controller ?? TextEditingController(text: widget.initialValue);
    final suffix = widget.type == ZtTextFieldType.password
        ? IconButton(
            icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => _obscure = !_obscure),
          )
        : null;

    return TextField(
      controller: controller,
      obscureText: widget.type == ZtTextFieldType.password ? _obscure : false,
      onChanged: (v) {
        final err = _validate(v);
        setState(() => _error = err);
        widget.onChanged?.call(v);
      },
      decoration: InputDecoration(
        labelText: widget.label,
        hintText: widget.hint,
        prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon) : null,
        suffixIcon: suffix,
        errorText: _error,
      ),
      keyboardType: widget.type == ZtTextFieldType.email
          ? TextInputType.emailAddress
          : TextInputType.text,
    );
  }
}
