import 'package:flutter/material.dart';

class CustmButtom extends StatelessWidget {
  final void Function()? onPressed;
  final String? title;
  Color? color;
  CustmButtom({super.key, this.onPressed, required this.title, this.color});
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: color,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Text(
          '$title',
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
      ),
    );
  }
}

class CustmButtomUploadingImage extends StatelessWidget {
  final void Function()? onPressed;
  final String? title;

  final bool isSelect;
  CustmButtomUploadingImage(
      {super.key, this.onPressed, required this.title, required this.isSelect});
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: onPressed,
      color: isSelect ? Colors.orange : Colors.green,
     height: 35,
     minWidth: 200,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: Text(
          '$title',
          style: TextStyle(fontSize: 30, color: Colors.white),
        ),
      ),
    );
  }
}
