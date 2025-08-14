import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';



class FoodsScreen extends StatelessWidget {
  const FoodsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              CustomAppBar(text: 'Suggested Food', text1: ''),
              SizedBox(height: 10,),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildDayButton('160', isSelected: false),
                    _buildDayButton('161', isSelected: false),
                    _buildDayButton('162', isSelected: false),
                    _buildDayButton('163', isSelected: false),
                    _buildDayButton('164', isSelected: true),
                    _buildDayButton('165', isSelected: false),
                    _buildDayButton('166', isSelected: false),
                    _buildDayButton('167', isSelected: false),
                  ],
                ),
              ),
              SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.lightGreen.shade100,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Text(
                    'Veg',
                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView(
                  children: [
                    _buildFoodCard('images/Spinach.png','Spinach','One serving of spinach per week'),
                    _buildFoodCard('images/Spinach.png','Spinach','One serving of spinach per week'),
                    _buildFoodCard('images/Spinach.png','Spinach','One serving of spinach per week'),
                    _buildFoodCard('images/Spinach.png','Spinach','One serving of spinach per week'),
                    SizedBox(height: 10),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          'Non-Veg',
                          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    _buildFoodCard('images/fishicon.png','Fish','One serving of spinach per week'),
                    _buildFoodCard('images/fishicon.png','Fish','One serving of spinach per week'),
                    _buildFoodCard('images/fishicon.png','Fish','One serving of spinach per week'),  _buildFoodCard('images/fishicon.png','Fish','One serving of spinach per week'),
                    _buildFoodCard('images/fishicon.png','Fish','One serving of spinach per week'),
                    _buildFoodCard('images/fishicon.png','Fish','One serving of spinach per week'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDayButton(String day, {bool isSelected = false}) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4),
      child: CircleAvatar(
        backgroundColor: isSelected ? Colors.pinkAccent : Colors.teal,
        radius: 18,
        child: Text(
          day,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildFoodCard(String imagePath,String foodName, String description) {
    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          children: [
            CircleAvatar(
              child: Image.asset(
                imagePath,

                color: Colors.pinkAccent,
              ),
            ),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    foodName,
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