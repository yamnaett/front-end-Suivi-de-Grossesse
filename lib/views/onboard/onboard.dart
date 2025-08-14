import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/Constants/colors.dart';
import 'package:pregnancytrackerapp/views/Authentication/login_screen.dart';
import 'package:pregnancytrackerapp/widgets/custombtn.dart';



class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  OnboardingScreenState createState() => OnboardingScreenState();
}

class OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _controller,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [
                OnboardingPage(
                  image: 'images/o1.png',
                  title: 'Safe Bump',
                  description: 'Welcome to SafeBump, your trusted partner for a safe and happy pregnancy journey.',
                ),
                OnboardingPage(
                  image: 'images/o2.png',
                  title: 'Tracking Tools',
                  description: 'The app will provide tracking tools to help you track your baby’s progress, including symptom tracking, contraction timing, and breastfeeding stats.',
                ),
                OnboardingPage(
                  image: 'images/o3.png',
                  title: 'Educational Resources',
                  description: 'The app will provide educational resources to help users learn about maternal health, including articles, videos, and podcasts.',
                ),
                OnboardingPage(
                  image: 'images/o4.png',
                  title: 'Community Support',
                  description: 'The app will provide a community support feature to help users connect with others, share experiences, and receive support.',
                ),
                OnboardingPage(
                  image: 'images/o5.png',
                  title: 'Appointment Scheduler',
                  description: 'The app will allow users to schedule and manage their appointments with healthcare providers, such as doctors and midwives.',
                  isLastPage: true,
                ),

              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              5,
                  (index) => AnimatedContainer(
                duration: Duration(milliseconds: 300),
                margin: EdgeInsets.symmetric(horizontal: 5),
                height: 8,
                width: _currentPage == index ? 20 : 8,
                decoration: BoxDecoration(
                  color: _currentPage == index ? AppColors.buttonColor : Colors.grey,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

class OnboardingPage extends StatelessWidget {
  final String image;
  final String title;
  final String description;
  final bool isLastPage;

  const OnboardingPage({super.key,
    required this.image,
    required this.title,
    required this.description,
    this.isLastPage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 250),
          SizedBox(height: 20),
          Text(
            title,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color:AppColors.buttonColor),
          ),
          SizedBox(height: 10),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),
          SizedBox(height: 20),
          if (isLastPage)
           CustomButton(text: 'Get Started', onTap: (){

             Navigator.push(context, MaterialPageRoute(builder: (_)=>LoginScreen()));

           })
        ],
      ),
    );
  }
}
