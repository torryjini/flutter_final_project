import 'package:flutter/material.dart';
import 'package:flutter_final_project/constant/sizes.dart';

class AuthTextField extends StatelessWidget {
  final String hint;
  final bool obscure;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;

  const AuthTextField({
    super.key,
    required this.hint,
    required this.obscure,
    required this.validator,
    required this.onSaved,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: Sizes.size14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          width: 2.0,
          color: Colors.black,
        ),
        borderRadius: BorderRadius.circular(Sizes.size28),
      ),
      child: TextFormField(
        obscureText: obscure,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(
            fontSize: Sizes.size16,
            color: Colors.grey.shade400,
          ),
        ),
        validator: validator,
        onSaved: onSaved,
      ),
    );
  }
}
