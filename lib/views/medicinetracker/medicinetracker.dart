import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';

class MedicineTrackingScreen extends StatelessWidget {
  const MedicineTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Sample medicine data
    final List<Map<String, dynamic>> medicines = [
      {
        "name": "Folic Acid",
        "instructions": "Take 1 tablet after breakfast",
        "time": "Morning",
        "dosage": "5 mg",
      },
      {
        "name": "Iron Supplement",
        "instructions": "Take 1 tablet with lunch",
        "time": "Afternoon",
        "dosage": "10 mg",
      },
      {
        "name": "Vitamin D",
        "instructions": "Take 1 tablet after dinner",
        "time": "Evening",
        "dosage": "2000 IU",
      },
      {
        "name": "Calcium Supplement",
        "instructions": "Take 2 tablets before bedtime",
        "time": "Night",
        "dosage": "500 mg",
      }, {
        "name": "Folic Acid",
        "instructions": "Take 1 tablet after breakfast",
        "time": "Morning",
        "dosage": "5 mg",
      },
      {
        "name": "Iron Supplement",
        "instructions": "Take 1 tablet with lunch",
        "time": "Afternoon",
        "dosage": "10 mg",
      },
      {
        "name": "Vitamin D",
        "instructions": "Take 1 tablet after dinner",
        "time": "Evening",
        "dosage": "2000 IU",
      },
      {
        "name": "Calcium Supplement",
        "instructions": "Take 2 tablets before bedtime",
        "time": "Night",
        "dosage": "500 mg",
      },
    ];

    return Scaffold(

      body: SafeArea(
        child: Column(
          children: [
            // Medicine Days Selector
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: CustomAppBar(text: 'Medicine', text1: ''),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(30, (index) {
                    bool isSelected = index == 3; // Highlight the 4th day as selected
                    return GestureDetector(
                      onTap: () {
                        // Add day selection functionality
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 8.0),
                        padding: const EdgeInsets.all(12.0),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected ? Colors.pink : Colors.teal,
                        ),
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            // Medicine List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 13.0),
                itemCount: medicines.length,
                itemBuilder: (context, index) {
                  final medicine = medicines[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 10.0),
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.0),
                      boxShadow: [
                        BoxShadow(
                          color: Color.fromARGB((0.2 * 255).toInt(), 128, 128, 128), // Equivalent to Colors.grey with 20% opacity
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 28,
                              backgroundColor: Colors.pink[50],
                              child: Icon(Icons.medical_services, color: Colors.pink),
                            ),
                            SizedBox(width: 16.0),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    medicine['name'],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4.0),
                                  Text(
                                    medicine['instructions'],
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.notifications, color: Colors.grey),
                              onPressed: () {
                                // Add reminder functionality
                              },
                            ),
                          ],
                        ),
                        SizedBox(height: 12.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Time: ${medicine['time']}',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            Text(
                              'Dosage: ${medicine['dosage']}',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            // Add Medicine Button

          ],
        ),
      ),
    );
  }
}
