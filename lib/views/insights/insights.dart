import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';

import 'insghtsdetails.dart';

class InsightsScreen extends StatelessWidget {
  const InsightsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (_)=>PeriodAdviceScreen()));
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // Week Tracker
                  CustomAppBar(text: 'Insights', text1: ''),
                  const SizedBox(height: 6),

                  const Text(
                    "Trending now",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Weekly Info Card
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Text(
                    "When to have sex",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Weekly Info Card
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Top picks for 20-Something",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Weekly Info Card
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Image.asset('images/insightttttt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/insightttttt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/insightttttt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/insightttttt.png'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Text(
                    "Can you be pregnant",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Weekly Info Card
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                      ],
                    ),
                  ),
                  const Text(
                    "Most searched video",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Weekly Info Card
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),
                  const Text(
                    "Common question answered",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Weekly Info Card
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                        SizedBox(
                          width: 5,
                        ),
                        Image.asset('images/inssightt.png'),
                      ],
                    ),
                  ),
                  // Weekly Info Card

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final String imagePath; // Path to the asset image
  final String title;

  const FeatureTile({required this.imagePath, required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle tile tap
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              width: 40,
              height: 40,
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
