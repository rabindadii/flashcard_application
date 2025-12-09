import 'package:flashcard_application/components/button.dart';
import 'package:flutter/material.dart';

class DialogBox extends StatelessWidget{
  const DialogBox({super.key});

  @override
  Widget build(BuildContext context){
    return AlertDialog(
      backgroundColor: const Color.fromRGBO(245, 245, 245, 1),
      content: Container(
        height: 140,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            //text
            TextField(
              decoration: InputDecoration(
                hintText: "New Subject",
                hintStyle:TextStyle(color: Color.fromRGBO(0, 0, 0, 0.5)),
              ),
            ),
            //buttoons
            
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
              Button(text: "Save", isPrimary: true, onPressed: (){}),

              const SizedBox(width: 8),

              Button(text: "Cancel", isPrimary: false, onPressed: (){}),
            ],)
          ],
        ),
      ),
    );
  }
}