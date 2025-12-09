import 'package:flutter/material.dart';

class SubjectList extends StatelessWidget{
  final String subjectName;
  final int flashcardTotal;
  //individual flashcards
  
  //constructor
  SubjectList({
    super.key,
    required this.subjectName,
    required this.flashcardTotal,
  });

  
  //edit subject button
  void editSubject(){
    print("I wanna edit");
  }

  @override
  Widget build(BuildContext context){
    //variables

    return Padding(
      padding: const EdgeInsets.only(top: 10, right: 25, left: 25),
      child: SizedBox( //need sized box para ma set height and width
        height: 89,
        width: 345,
        child: Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color:Color.fromRGBO(245, 245, 245, 1),
            borderRadius: BorderRadius.circular(12),
            boxShadow: const[
              BoxShadow(
                color: Color.fromARGB(25, 0, 0, 0),
                blurRadius: 8.1,
                offset:Offset(0, 0),
                spreadRadius: 0,
                blurStyle: BlurStyle.normal,
              ),
            ]
          ),
            
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text( //SUBJECT NAME
                      subjectName,
                      style: TextStyle(
                        color:Color.fromRGBO(67, 55, 93, 1),
                        fontSize: 16,
                        fontFamily: "Roboto",
                      ),
                    ),
                      
                    Text( //Number of flashcard
                      flashcardTotal.toString() + " Flashcards",
                      style: TextStyle(
                        color: Color.fromRGBO(0, 0, 0, 0.5),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        fontFamily: "Roboto",
                      ),
                    ),
                  ],
                ),

                IconButton(
                  onPressed: editSubject, 
                  icon: Icon(
                    Icons.edit,
                    color: Color.fromRGBO(79, 10, 229, 1),
                  ),
                ),
              ],
            )
        ),
      ),
    );
  }
}