import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/custombtn.dart';



// Mood Selection Screen
class MoodSelectionScreen extends StatefulWidget {
  const MoodSelectionScreen({super.key});

  @override
  MoodSelectionScreenState createState() => MoodSelectionScreenState();
}

class MoodSelectionScreenState extends State<MoodSelectionScreen> {
  String? _selectedMood;

  void _selectMood(String mood) {
    setState(() {
      _selectedMood = mood;
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(context),
              SizedBox(height: 24),
              Text(
                  'How are you feeling right now?',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
              ),
              SizedBox(height: 16),
              Expanded(
                child: _buildMoodButtons(),
              ),
              _buildSaveButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () {
            // Handle back navigation
          },
        ),
        Text(
          'Mood Tracker',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage('images/mood.png') // Provide path to your image
        ),
      ],
    );
  }

  Widget _buildMoodButtons() {
    final List<String> moods = [
      'Happiness', 'Joy', 'Excitement',
      'Satisfaction', 'Love', 'Gratitude',
      'Affection', 'Enthusiasm', 'Cheerful', 'Contentment',
      'Frustration', 'Fear', 'Surprise',
      'Sadness', 'Anger', 'Pain',
      'Boredom', 'Indifference',
    ];
    return Wrap(
      spacing: 8.0, // Horizontal spacing between buttons
      runSpacing: 8.0, // Vertical spacing between buttons
      children: moods.map((mood) => _buildMoodButton(mood)).toList(),
    );
  }

  Widget _buildMoodButton(String mood) {
    bool isSelected = _selectedMood == mood;
    Color buttonColor;
    Color textColor;

    switch (mood) {
      case 'Happiness':
      case 'Joy':
      case 'Excitement':
      case 'Satisfaction':
      case 'Love':
      case 'Gratitude':
      case 'Affection':
      case 'Enthusiasm':
      case 'Cheerful':
      case 'Contentment':
        buttonColor = isSelected ? Colors.green.shade200 : Colors.green[50]!;
        textColor = Colors.black87;
        break;
      case 'Frustration':
      case 'Fear':
      case 'Surprise':
        buttonColor = isSelected ? Colors.red.shade200 : Colors.red[50]!;
        textColor = Colors.black87;
        break;
      case 'Sadness':
      case 'Anger':
      case 'Pain':
        buttonColor = isSelected ? Colors.red.shade300 : Colors.red[100]!;
        textColor = Colors.black87;
        break;
      case 'Boredom':
      case 'Indifference':
        buttonColor = isSelected ? Colors.amber.shade200 : Colors.amber[50]!;
        textColor = Colors.black87;
        break;
      default:
        buttonColor = Colors.grey.shade300;
        textColor = Colors.black87;
    }

    return InkWell(
      onTap: () => _selectMood(mood),
      child: Chip(
          label: Text(
            mood,
            style: TextStyle(color: textColor),
          ),
          backgroundColor: buttonColor,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0)
          )
      ),
    );
  }
  Widget _buildSaveButton(BuildContext context) {
    return CustomButton(text: 'Save', onTap: (){
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => JournalScreen()
          )
      );
    });
  }
}

// Journal Screen
class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> journalEntries = [
      {'date': 'Today 11:42', 'emotion': 'Cheerful'},
      {'date': '01 Oct 12:42', 'emotion': 'Boredom'}, {'date': 'Today 11:42', 'emotion': 'Cheerful'},
      {'date': '01 Oct 12:42', 'emotion': 'Boredom'}, {'date': 'Today 11:42', 'emotion': 'Cheerful'},
      {'date': '01 Oct 12:42', 'emotion': 'Boredom'}, {'date': 'Today 11:42', 'emotion': 'Cheerful'},
      {'date': '01 Oct 12:42', 'emotion': 'Boredom'}, {'date': 'Today 11:42', 'emotion': 'Cheerful'},
      {'date': '01 Oct 12:42', 'emotion': 'Boredom'}, {'date': 'Today 11:42', 'emotion': 'Cheerful'},
      {'date': '01 Oct 12:42', 'emotion': 'Boredom'},
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(context),
              SizedBox(height: 24),
              Text(
                  'Journal',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)
              ),
              SizedBox(height: 16),
              Expanded(
                  child: ListView.builder(
                      itemCount: journalEntries.length,
                      itemBuilder: (context, index) {
                        final entry = journalEntries[index];
                        return _buildJournalEntry(entry['date']!, entry['emotion']!, context);
                      }
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildTopBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: Icon(Icons.arrow_back_ios, size: 20),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        Text(
          'Mood Tracker',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage('images/mood.png') // Provide path to your image
        ),
      ],
    );
  }

  Widget _buildJournalEntry(String date, String emotion, BuildContext context){
    Color color;
    switch (emotion) {
      case 'Cheerful':
        color = Colors.green.shade200;
        break;
      case 'Boredom':
        color = Colors.amber.shade200;
        break;
      default:
        color = Colors.grey.shade300;
    }
    return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: Card(

          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(date,
                    style: Theme.of(context).textTheme.bodyMedium
                ),
                Container(
                    padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                    decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(8.0)
                    ),
                    child: Text(emotion, style: Theme.of(context).textTheme.bodyMedium)
                )
              ],
            ),
          ),
        )
    );
  }
}