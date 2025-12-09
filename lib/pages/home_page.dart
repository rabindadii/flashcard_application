import 'package:flashcard_application/components/dialog_box.dart';
import 'package:flashcard_application/components/subject_list.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //list of subjects
  List listOfSubjects = [
    ["My Subject", 0],
    ["OOP", 1],
    ["Discrete Mathematics", 10],
  ];

  void addSubject(){
    print("I want to add");
    showDialog(
      context: context,
      builder: (context){
        return DialogBox();
      },
    );
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      backgroundColor: const Color.fromRGBO(245, 245, 245, 1),
      appBar: AppBar(
        // title: Text(
        //   "Home Page",
        //   style: TextStyle(color: const Color.fromARGB(150, 255, 255, 255)),
        // ),
        backgroundColor: const Color.fromARGB(255, 67, 55, 93),
      ),

      //HEADER
      body: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom:25),
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 45),
                  
                    decoration:BoxDecoration(
                      color: const Color.fromARGB(255, 67, 55, 93),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(24),
                        bottomRight: Radius.circular(24),
                      ),
                    ),
                            
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Subjects", 
                          style: TextStyle(
                            color:const Color.fromRGBO(245, 245, 245, 1),
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Roboto',
                            fontSize: 36,
                            ),
                          ),
                            
                        Text(
                          "What to Study?", 
                          style: TextStyle(
                            color:const Color.fromRGBO(245, 245, 245, 130),
                            fontFamily: 'Roboto',
                            fontSize: 14,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          //BODY
          // Expanded(
          //   child: ListView(
          //     children: [
          //       SubjectList(
          //         subjectName: "OOP", 
          //         flashcardTotal: 1,
          //       ),
          //     ],
          //   ),
          // ),

          Expanded(
            child: ListView.builder(
              itemCount: listOfSubjects.length, //how many subjects
              itemBuilder:(context, index){
                return SubjectList(
                  subjectName: listOfSubjects[index][0], 
                  flashcardTotal: listOfSubjects[index][1],
                  );
              },
            ),
          ),

          //BOTTOM BAR
          Container(
            padding: const EdgeInsets.only(bottom: 40, top: 25, right: 25, left: 25),
            decoration: BoxDecoration(
              color:const Color.fromRGBO(245, 245, 245, 1),
              boxShadow: [
                BoxShadow(
                  color: Color.fromARGB(25, 0, 0, 0),
                  blurRadius: 8.1,
                  offset: Offset(0, 0),
                  spreadRadius: 0,
                  blurStyle: BlurStyle.normal,
                ),
              ],
            ),
            child: SizedBox(
                height: 56,
                width: double.infinity,
              child: FloatingActionButton.extended(
                onPressed: addSubject,
                backgroundColor: const Color.fromARGB(255, 67, 55, 93),
                label: Text(
                  "Add a subject",
                  style: TextStyle(
                    color:const Color.fromRGBO(245, 245, 245, 1),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}