import 'package:flutter/material.dart';

class Button extends StatelessWidget{
  //button properties
  final String text;
  final VoidCallback onPressed; //just returns void
  final bool isPrimary;
  //button constructor
  const Button({super.key, required this.text, required this.isPrimary, required this.onPressed});


  @override

  Widget build(BuildContext context){
    return Material(
      elevation: 0,
      borderRadius: BorderRadius.circular(24),
      child: MaterialButton(
        onPressed: onPressed,
        color: isPrimary
          ? const Color.fromARGB(255, 67, 55, 93)
          : Color.fromRGBO(245, 245, 245, 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        // bakla si josh
        child: isPrimary
          ? Text(
              text,
              style: TextStyle(color: Color.fromRGBO(245, 245, 245, 1)),
            )
          : Text(text),
      ),
    );
  }

}