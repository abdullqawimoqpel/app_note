import 'package:flutter/material.dart';

class TextFormfieldWidgetAdd extends StatelessWidget {
  final String? hintText;
  final TextEditingController? mycontoller;
  final String? Function(String?)? validator;
  const TextFormfieldWidgetAdd(
      {super.key,
      @required this.hintText,
      @required this.validator,
      @required this.mycontoller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: mycontoller,
      decoration: InputDecoration(
        contentPadding:
            const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        hintText: hintText,
        filled: true,
        fillColor: Colors.grey[200],
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide:
                const BorderSide(color: Color.fromARGB(255, 233, 232, 232))),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(50),
            borderSide: const BorderSide(color: Colors.grey)),
      ),
    );
  }
}
