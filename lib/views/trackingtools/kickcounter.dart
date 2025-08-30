import 'package:flutter/material.dart';

class KickCounterScreen extends StatefulWidget {
  const KickCounterScreen({super.key});

  @override
  KickCounterScreenState createState() => KickCounterScreenState();
}

class KickCounterScreenState extends State<KickCounterScreen> {
  bool isCounting = false;
  int kickCount = 0;
  DateTime? startTime;
  List<Map<String, dynamic>> journalEntries = [];

  void toggleCounting() {
    setState(() {
      if (isCounting) {
        // Stop counting
        final duration = DateTime.now().difference(startTime!);
        journalEntries.insert(0, {
          "date": startTime!,
          "duration": duration,
          "kicks": kickCount,
        });
        isCounting = false;
        kickCount = 0;
      } else {
        // Start counting
        isCounting = true;
        startTime = DateTime.now();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kick Counter"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF1F6), Color(0xFFFDEEF4)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            // Circular Button
            SizedBox(height: 30),
            Center(
              child: GestureDetector(
                onTap: toggleCounting,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [Color(0xFFFF9AB8), Color(0xFFFF74A8)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Color.fromRGBO(0, 0, 0, 0.1), // Black with 10% opacity
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      isCounting ? "Stop" : "Start",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            if (isCounting)
              Column(
                children: [
                  Text(
                    "${startTime?.hour}:${startTime?.minute} Start of counting",
                    style: TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "01:59:58 Time remaining",
                    style: TextStyle(fontSize: 16, color: Colors.black),
                  ),
                ],
              ),
            SizedBox(height: 32),
            // Journal Section
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Journal",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Expanded(
                    child: ListView.builder(
                      itemCount: journalEntries.length,
                      itemBuilder: (context, index) {
                        final entry = journalEntries[index];
                        final duration = entry["duration"] as Duration;
                        return ListTile(
                          title: Text(
                            "${entry["date"].day} Oct ${entry["date"].hour}:${entry["date"].minute}",
                          ),
                          subtitle: Text(
                            "${duration.inMinutes}:${duration.inSeconds % 60} - ${entry["kicks"]} Kicks",
                          ),
                        );
                      },
                    ),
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
