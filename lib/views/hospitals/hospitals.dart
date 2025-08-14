import 'package:flutter/material.dart';

import 'hospitaldetails.dart';

class HospitalScreen extends StatelessWidget {
  const HospitalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Map Background
          Positioned.fill(
            child: Image.asset(
              'images/mapppp.PNG', // Replace with your map image asset
              fit: BoxFit.cover,
            ),
          ),
          // Foreground Content
          Positioned.fill(
            child: Column(
              children: [
                // Header
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Hospitals',
                        style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                      ),
                      Icon(Icons.more_vert, color: Colors.black),
                    ],
                  ),
                ),
                // Foreground Container
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(top: 150.0),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(16.0)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Location and Search
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 10,),
                              Row(
                                children: [
                                  Text(
                                    'Your Location',
                                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                  ),
                                  Spacer(),
                                  Icon(Icons.place_outlined)
                                ],
                              ),
                              SizedBox(height: 8.0),
                              TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search hospitals',
                                  prefixIcon: Icon(Icons.search),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                    borderSide: BorderSide.none,
                                  ),
                                  fillColor: Colors.grey[200],
                                  filled: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Hospital List
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 7.0),
                            itemCount: 10, // Replace with your dynamic list count
                            itemBuilder: (context, index) {
                              return GestureDetector(
                                onTap: (){
                                  Navigator.push(context, MaterialPageRoute(builder: (_)=>HospitalDetailScreen()));
                                },
                                child: Card(
                                  color: Colors.white,
                                  margin: const EdgeInsets.only(bottom: 10.0),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12.0),
                                  ),
                                  child: ListTile(
                                    leading: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.asset(
                                        'images/hospitalsdetails.png', // Replace with your hospital image asset

                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    title: Text('Doctor Hospitals'),
                                    subtitle: Text('Hospital full location, complete address'),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
