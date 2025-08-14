import 'package:flutter/material.dart';



class ArticleDetailScreen extends StatelessWidget {
  final String imageUrl = 'images/articlesdetails.png'; // Path to the image asset
  final String articleTitle = 'Pregnancy yoga';
  final String articleText = 'Pregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation. Pregnancy Yoga helps alleviate the effect of common symptoms such asPregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation. Pregnancy Yoga helps alleviate the effect of common symptoms such asPregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation. Pregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation. Pregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation. Pregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation.';

  const ArticleDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
            children: [
              Stack(
                  children: [
                    Image.asset(
                        imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 250
                    ),
                    Positioned(
                        top: 10,
                        left: 10,
                        right: 10,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: Icon(Icons.arrow_back, color: Colors.white),
                              onPressed: () {
                                // Handle back navigation
                              },
                            ),
                            IconButton(
                              icon: Icon(Icons.more_vert, color: Colors.white),
                              onPressed: () {
                                // Handle More options
                              },
                            )
                          ],
                        )
                    )
                  ]
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                    articleTitle,
                                    style: Theme.of(context).textTheme.headlineSmall,

                                ),
                                Icon(Icons.bookmark_border, color: Colors.black54),
                              ],
                            ),
                            SizedBox(height: 16),
                            Text(
                              articleText,
                              style: Theme.of(context).textTheme.bodyMedium,
                            )
                          ],
                        )
                    )
                ),
              ),
            ]
        ),
      ),
    );
  }
}