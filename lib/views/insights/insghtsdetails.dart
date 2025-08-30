import 'package:flutter/material.dart';



class PeriodAdviceScreen extends StatelessWidget {
  const PeriodAdviceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ListView(
            children: [
              Text(
                  'What should you not do in period?',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center
              ),
              SizedBox(height: 16),
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Image.asset(
                    'images/singleinsightss.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 24),
              _buildAdviceSection(context,
                title: 'Do not eat foods that contain a lot of salts',
                text: 'When you are having a period, excess intake of salts causes pain in your abdomen and a lack of water in your body. So if you want to avoid this issue, you should stop eating foods that contain a lot of salt just before one week your period starts.',
              ),
              SizedBox(height: 16),
              _buildAdviceSection(context,
                title: 'Stop drinking too much coffee',
                text: 'Coffee contains too much caffeine that is very harmful during a period. You should take only one cup of coffee each day during the period. Taking in a lot of caffeine causes belly pain and other such discomforts.',
              ),
              SizedBox(height: 16),
              _buildAdviceSection(context,
                title: 'Do not wear the same pad throughout the whole day',
                text: 'When you do not change your pad, it causes a lot of moisture. This moisture can further cause infection and rashes, and you may feel a lot of itching. That is why you should keep on changing it every 6-8 hours.',
              ),
              SizedBox(height: 16),
              _buildAdviceSection(context,
                title: 'Avoid smoking',
                text: 'Smoking can increase the supply of hormones that worsens the period. So it is very necessary to keep yourself away from smoking during a period.',
              ),
              SizedBox(height: 16),
              _buildAdviceSection(context,
                title: 'Do not wax or shave your private part',
                text: 'During the period, your private part skin becomes more sensitive. In such a condition, if you do wax, it can cause allergic reactions on your private part. So avoid waxing it during your period.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAdviceSection(BuildContext context, {required String title, required String text}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}