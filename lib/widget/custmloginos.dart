import 'package:flutter/material.dart';

class CustmLoginus extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    
    return Center(
                  child: Container(
                    alignment: Alignment.center,
                    margin: const EdgeInsets.all(10),
                    padding: const EdgeInsets.all(20),
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(70)),
                    child: Image.asset(
                      "image/Logo (2).png",
                      height: 40,
                    ),
                  ),
                );
  }
}