import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';

import 'exercidedetailscreen.dart';



class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen({super.key});

  @override
  ExerciseScreenState createState() => ExerciseScreenState();
}

class ExerciseScreenState extends State<ExerciseScreen> {
  int _selectedTab = 0; // 0 for First, 1 for Second, 2 for Third

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              CustomAppBar(text: 'Exercises', text1: ''),
              SizedBox(height: 10,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildTrimesterButton('First trimester', 0),
                    SizedBox(width: 5,),
                    _buildTrimesterButton('Second trimester', 1),
                    SizedBox(width: 5,),
        
                    _buildTrimesterButton('Third trimester', 2),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Expanded(
                  child: GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (_)=>ExerciseDetailScreen()));
                    },
                    child: ListView.builder(
                      itemCount: 10,
                      itemBuilder: (context, index){
                        return  _buildExerciseCard('images/Yoga.png','Viparita Karani','First lie down on your back and exhale, then sit up.');
                      },
                    ),
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrimesterButton(String text, int tabIndex) {
    final isSelected = _selectedTab == tabIndex;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = tabIndex;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.pinkAccent : Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }


  Widget _buildExerciseCard(String imagePath,String exerciseName, String description) {
    return Card(
      elevation: 0.5,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.redAccent,
              child: Image.asset(
                imagePath,
              
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    exerciseName,
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  Text(
                    description,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}