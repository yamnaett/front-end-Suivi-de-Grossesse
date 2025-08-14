import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';

class PregnancyScreen extends StatelessWidget {
  const PregnancyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              CustomAppBar(text: 'Pregnancy Tracking', text1: ''),
              SizedBox(height: 5),
              _buildInfoBlock(context), // Pass context here
              SizedBox(height: 5),
              _buildWeekIndicator(),
              SizedBox(height: 10),
              _buildProgressBar(context), // Pass context here
              SizedBox(height: 5),
              _buildInfoCards(context), // Pass context here
            ],
          ),
        ),
      ),
    );
  }

  // Top Bar

  // Info Block
  Widget _buildInfoBlock(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildInfoColumn('1g', 'weight', context), // Pass context here
        Image.asset(
          'images/babbbyy.png', // Provide a path to your image
          height: 150,
          fit: BoxFit.contain,
        ),
        _buildInfoColumn('1.6 cm', 'length', context), // Pass context here
      ],
    );
  }

  Widget _buildInfoColumn(String value, String label, BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  // Week Indicator
  Widget _buildWeekIndicator() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(11, (index) {
          bool isCurrentWeek = (index == 2);
          return _buildWeekCircle(index + 5, isCurrentWeek);
        }),
      ),
    );
  }

  Widget _buildWeekCircle(int weekNumber, bool isCurrentWeek) {
    return Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isCurrentWeek ? Colors.orangeAccent : Colors.pink[100],
      ),
      child: Text(
        weekNumber.toString(),
        style: TextStyle(
          color: isCurrentWeek ? Colors.white : Colors.black87,
        ),
      ),
    );
  }

  // Progress Bar
  Widget _buildProgressBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '7 weeks and 3 days',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              '1 trimester',
              style: TextStyle(color: Colors.black54),
            ),
          ],
        ),
        SizedBox(height: 8),
        LinearProgressIndicator(
          value: 0.25,
          backgroundColor: Colors.grey[200],
          minHeight: 10.0,
          valueColor:
              AlwaysStoppedAnimation(Theme.of(context).colorScheme.secondary),
        ),
        SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Date of labor 07-Jul-2024',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Text(
              '32 weeks and 4 days left',
              style: Theme.of(context).textTheme.bodySmall,
            )
          ],
        )
      ]),
    );
  }

  // Info Cards
  Widget _buildInfoCards(BuildContext context) {
    return Expanded(
      child: ListView(children: [
        _buildInfoCard(
            'Baby',
            'In week 8 the embryo looks more and more like a human, instead of an alien. The head is about half of the entire body length. The little face continues to',
            context),
        SizedBox(height: 16),
        _buildInfoCard(
            'Mom',
            'In week 8, people around you still won\'t notice your growing belly, but you might find yourself having trouble buttoning your favorite tight jeans. Close-',
            context),
        SizedBox(height: 16),
        _buildInfoCard(
            'Useful advice',
            'Of course, we\'re talking about a normally-progressing pregnancy with no complications. If that\'s the case, sex is definitely allowed',
            context),
      ]),
    );
  }

  Widget _buildInfoCard(String title, String text, BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            SizedBox(height: 8),
            Text(text, style: Theme.of(context).textTheme.bodyMedium),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: Theme.of(context).colorScheme.secondary,
                    size: 20,
                  ),
                  onPressed: () {
                    // Handle navigation to detailed view
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
