import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/views/articls/articles.dart';
import 'package:pregnancytrackerapp/views/hospitals/hospitals.dart';
import 'package:pregnancytrackerapp/views/medicinetracker/medicinetracker.dart';
import 'package:pregnancytrackerapp/views/suggestfoods/foodsscreen.dart';
import 'package:pregnancytrackerapp/views/trackingtools/trackingtools.dart';
import 'package:pregnancytrackerapp/views/videos/videos.dart';
import '../exercisescreen/exercisescreen.dart';
import '/rendezvous/rendezvous_page.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Section Title
              const Text(
                "Suggested for you",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 7),
              // Horizontal Banners
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildBanner('images/banner.png'),
                    const SizedBox(width: 10),
                    _buildBanner('images/banner2.png'),
                  ],
                ),
              ),

              const SizedBox(height: 8),
              // Tracking Tools
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => TrackingToolsScreen()),
                  );
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    'images/tools.png',
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 5),
              // Features Grid
              Expanded(
                child: GridView.count(
                  crossAxisCount: 3,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.20,
                  children: [
                    _buildFeatureTile(
                      context,
                      title: "Medicines",
                      icon: Icons.medical_services,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MedicineTrackingScreen(),
                          ),
                        );
                      },
                    ),
                    _buildFeatureTile(
                      context,
                      title: "Exercises",
                      icon: Icons.fitness_center,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ExerciseScreen()),
                        );
                      },
                    ),
                    _buildFeatureTile(
                      context,
                      title: "Hospitals",
                      icon: Icons.local_hospital,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => HospitalScreen()),
                        );
                      },
                    ),
                    _buildFeatureTile(
                      context,
                      title: "Articles",
                      icon: Icons.article,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => ArticlesScreen()),
                        );
                      },
                    ),
                    _buildFeatureTile(
                      context,
                      title: "Videos",
                      icon: Icons.play_circle_fill,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => VideosScreen()),
                        );
                      },
                    ),
                    _buildFeatureTile(
                      context,
                      title: "Food",
                      icon: Icons.restaurant,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => FoodsScreen()),
                        );
                      },
                    ),
                    // Appointments Tile
                    _buildFeatureTile(
                      context,
                      title: "Appointments",
                      icon: Icons.calendar_today,
                      onTap: () {
                        Navigator.pushNamed(context, '/rendezvous');
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 6),
              // Insights Section
              const Text(
                "My daily Insights . Today",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              // Weekly Info Card
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Image.asset('images/in1.png'),
                    const SizedBox(width: 5),
                    Image.asset('images/in3.png'),
                    const SizedBox(width: 5),
                    Image.asset('images/in2.png'),
                    const SizedBox(width: 5),
                    Image.asset('images/in1.png'),
                    const SizedBox(width: 5),
                    Image.asset('images/in3.png'),
                    const SizedBox(width: 5),
                    Image.asset('images/in2.png'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Reusable method for feature tiles
  Widget _buildFeatureTile(
    BuildContext context, {
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 36, color: Colors.blueAccent),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable method for banners
  Widget _buildBanner(String imagePath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(imagePath, width: 250, height: 120, fit: BoxFit.cover),
    );
  }
}
