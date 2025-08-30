import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/Constants/colors.dart';
import 'package:pregnancytrackerapp/views/profile/profile_form.dart';

// 💡 Le formulaire qu'on a créé

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bgColor,
        leading: IconButton(
          icon: Icon(Icons.menu),
          onPressed: () {
            // Handle menu open
          },
        ),
        title: Text('16th Week'),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert),
            onPressed: () {
              // Handle more options
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        // 💡 pour pouvoir scroller jusqu'au bas
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildDayButton('161'),
                  _buildDayButton('162'),
                  _buildDayButton('163'),
                  _buildDayButton('164', isSelected: true),
                  _buildDayButton('165'),
                  _buildDayButton('166'),
                  _buildDayButton('167'),
                  _buildDayButton('168'),
                  _buildDayButton('169'),
                ],
              ),
            ),
            SizedBox(height: 20),
            Card(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(13.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      child: Image.asset('images/baby.png'),
                    ),
                    Spacer(),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Baby Weight', style: TextStyle(fontSize: 12)),
                            SizedBox(width: 60),
                            Text('Days Left', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        Row(
                          children: [
                            Text('110 gr',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            SizedBox(width: 65),
                            Text('166 days',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Text('Baby Height', style: TextStyle(fontSize: 12)),
                            SizedBox(width: 60),
                            Text('Week Left', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        Row(
                          children: [
                            Text('50 cm',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                            SizedBox(width: 65),
                            Text('15 Week',
                                style: TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            Text('Saved Videos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            SizedBox(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildVideoCard('images/savevideo.png'),
                  _buildVideoCard('images/savevideo.png'),
                ],
              ),
            ),
            SizedBox(height: 20),
            Text('Saved Articles',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            SizedBox(
              height: 150,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildArticleCard('images/savearticles.png'),
                  _buildArticleCard('images/savearticles.png'),
                ],
              ),
            ),
            SizedBox(height: 30),
            Divider(),
            SizedBox(height: 10),
            Text('Informations de profil',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),
            ProfileForm(), // 💡 Le formulaire de gestion de profil ici
          ],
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

  Widget _buildVideoCard(String imagePath) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      child: Stack(
        alignment: Alignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              imagePath,
              width: 200,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          IconButton(
            icon: Icon(
              Icons.play_circle_fill,
              size: 40,
              color: Colors.white,
            ),
            onPressed: () {
              //Add video play logic here
            },
          ),
        ],
      ),
    );
  }

  Widget _buildArticleCard(String imagePath) {
    return Container(
      margin: EdgeInsets.only(right: 10),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(
          imagePath,
          width: 200,
          height: 150,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
