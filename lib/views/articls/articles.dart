import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';

import 'articlesdetails.dart';

class ArticlesScreen extends StatelessWidget {
  final List<Map<String, String>> _articles = [
    {
      'title': 'Pregnancy yoga',
      'description':
          'Pregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation.',
      'image': 'images/articlessss.png',
    },
    {
      'title': 'Pregnancy yoga',
      'description':
          'Pregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation.',
      'image': 'images/articlessss.png',
    },{
      'title': 'Pregnancy yoga',
      'description':
          'Pregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation.',
      'image': 'images/articlessss.png',
    },
    {
      'title': 'Pregnancy yoga',
      'description':
          'Pregnancy Yoga helps alleviate the effect of common symptoms such as morning sickness, painful leg cramps, swollen ankles, and constipation.',
      'image': 'images/articlessss.png',
    },
  ];

  ArticlesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              CustomAppBar(text: 'Articles', text1: ''),
              Expanded(
                child: GestureDetector(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (_)=>ArticleDetailScreen()));
                  },
                  child: ListView.builder(
                    itemCount: _articles.length,
                    itemBuilder: (context, index) {
                      return _buildArticleCard(_articles[index], context);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArticleCard(Map<String, String> article, BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
          padding: const EdgeInsets.all(8.0),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  article['image']!,
                  fit: BoxFit.cover,
                  height: 150.0,
                  width: double.infinity,
                )),
            SizedBox(height: 8),
            Text(
              article['title']!,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: 3),
            Text(article['description']!,
                style: Theme.of(context).textTheme.bodySmall),
            Row(
              children: [
                Align(
                    alignment: Alignment.bottomLeft,
                    child: TextButton(
                      onPressed: () {},
                      child: Text('SAVE FOR LATER',
                          style: TextStyle(color: Colors.pinkAccent)),
                    )),
                Spacer(),
                Icon(Icons.bookmark,color: Colors.blue,)
              ],
            )
          ])),
    );
  }
}
