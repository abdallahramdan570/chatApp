import 'package:flutter/material.dart';

class CostumFormTextfield extends StatelessWidget {
  CostumFormTextfield({super.key, this.hintText, this.onChanged});
  String? hintText;
  Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return "field is required";
        }
        return null;
      },
      onChanged: onChanged,
      style: TextStyle(color: Colors.white),
      cursorColor: Colors.amber,
      obscureText: hintText == "Password" ? true : false,
      decoration: InputDecoration(
        // filled: true,
        label: Text(hintText!, style: TextStyle(color: Colors.white)),
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.white),

        border: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white, width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.deepOrange, width: 2),
        ),
      ),
    );
  }
}
