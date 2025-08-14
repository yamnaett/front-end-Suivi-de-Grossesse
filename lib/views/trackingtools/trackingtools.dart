import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/views/trackingtools/pregnancytracking.dart';
import 'package:pregnancytrackerapp/views/trackingtools/weighttracking.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';

import 'kickcounter.dart';
import 'moodtracker.dart';

class TrackingToolsScreen extends StatelessWidget {
  const TrackingToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomAppBar(text: 'Tracking Tools', text1: ''),
                // Week Tracker

                // Weekly Info Card

                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => PregnancyScreen()));
                  },
                  child: SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        'images/t1.png',
                        fit: BoxFit.cover,
                      )),
                ),
                const SizedBox(height: 3),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => MoodSelectionScreen()));
                  },
                  child: SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        'images/t4.png',
                        fit: BoxFit.cover,
                      )),
                ),
                const SizedBox(height: 3),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => WeightInputScreen()));
                  },
                  child: SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        'images/t3.png',
                        fit: BoxFit.cover,
                      )),
                ),
                const SizedBox(height: 3),
                GestureDetector(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => KickCounterScreen()));
                  },
                  child: SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        'images/t2.png',
                        fit: BoxFit.cover,
                      )),
                ),

                // Features Grid
              ],
            ),
          ),
        ),
      ),
    );
  }
}
