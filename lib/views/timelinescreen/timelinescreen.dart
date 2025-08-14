import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';

class TimelineScreen extends StatelessWidget {
  final List<Map<String, dynamic>> timelineData = [
    {
      "week": "Week 1",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 2",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 3",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 4",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 5",
      "description": "This first week is to analyze your...",
      "isActive": true
    },
    {
      "week": "Week 6",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 1",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 2",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 3",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 4",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
    {
      "week": "Week 5",
      "description": "This first week is to analyze your...",
      "isActive": true
    },
    {
      "week": "Week 6",
      "description": "This first week is to analyze your...",
      "isActive": false
    },
  ];

  TimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: CustomAppBar(text: 'TimeLine', text1: ''),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: timelineData.length,
                itemBuilder: (context, index) {
                  final item = timelineData[index];
                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          children: [
                            CircleAvatar(
                              radius: 8,
                              backgroundColor: item["isActive"]
                                  ? Colors.pink
                                  : Colors.pink.shade100,
                            ),
                            if (index != timelineData.length - 1)
                              Container(
                                width: 2,
                                height: 50,
                                color: Colors.pink.shade100,
                              ),
                          ],
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item["week"],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: item["isActive"]
                                      ? Colors.pink
                                      : Colors.black,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                item["description"],
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
