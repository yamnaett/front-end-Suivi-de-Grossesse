import 'package:flutter/material.dart';
import 'package:pregnancytrackerapp/widgets/customapp_bar.dart';
import 'package:pregnancytrackerapp/widgets/custombtn.dart';



// Weight Input Screen
class WeightInputScreen extends StatefulWidget {
  const WeightInputScreen({super.key});

  @override
  WeightInputScreenState createState() => WeightInputScreenState();
}

class WeightInputScreenState extends State<WeightInputScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _prePregnancyWeightController = TextEditingController(text: "61");
  final TextEditingController _currentWeightController = TextEditingController(text: "64");
  bool _remindToWeigh = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomAppBar(text: 'Weight Tracker', text1: ''),
                  SizedBox(height: 24),
                  Image.asset('images/weighttracker.png'),
                  Text(
                      'Weight before pregnancy',
                      style: Theme.of(context).textTheme.bodyMedium
                  ),
                  TextFormField(
                    controller: _prePregnancyWeightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Enter weight in kg',
                        suffixText: 'kg'
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter weight';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Text(
                      'Current weight',
                      style: Theme.of(context).textTheme.bodyMedium
                  ),
                  TextFormField(
                    controller: _currentWeightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Enter weight in kg',
                        suffixText: 'kg'
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter weight';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  CheckboxListTile(
                    title: Text('Remind to check weight', style: Theme.of(context).textTheme.bodyMedium),
                    value: _remindToWeigh,
                    onChanged: (newValue) {
                      setState(() {
                        _remindToWeigh = newValue!;
                      });
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  SizedBox(height: 24),
                  _buildSaveButton(context),
                ],
              ),
            ),
          ),
        ));
  }


  Widget _buildSaveButton(BuildContext context) {
    return CustomButton(text: '', onTap: (){
      if (_formKey.currentState!.validate()) {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => WeightJournalScreen(
                  prePregnancyWeight: int.parse(_prePregnancyWeightController.text),
                  currentWeight: int.parse(_currentWeightController.text,),
                ))
        );
      }
    });
  }
}


// Weight Journal Screen
class WeightJournalScreen extends StatefulWidget {
  final int prePregnancyWeight;
  final int currentWeight;
  const WeightJournalScreen({super.key, required this.prePregnancyWeight, required this.currentWeight});
  @override
  WeightJournalScreenState createState() => WeightJournalScreenState();
}

class WeightJournalScreenState extends State<WeightJournalScreen> {

  List<Map<String, dynamic>> journalEntries = [];
  final TextEditingController _newWeightController = TextEditingController();
  void _addEntry(int newWeight) {
    setState(() {
      final now = DateTime.now();
      final gain = newWeight - widget.prePregnancyWeight;
      final week = (now.difference(DateTime(2024, 1, 1)).inDays / 7).ceil(); // Dummy week calculation
      journalEntries.add({
        'date': '${now.day} ${now.month.monthName} ',
        'weight': newWeight,
        'gain': gain,
        'week': week
      });
    });
  }
  @override
  void initState() {
    super.initState();
    _addEntry(widget.currentWeight);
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
              CustomAppBar(text: 'Weight Tracker', text1: ''),
              SizedBox(height: 24),
              Image.asset('images/weighttracker.png'),
              Row(
                children: [
                  Expanded(
                      child: TextField(
                          controller: _newWeightController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'Enter new weight, kg',
                          )
                      )
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      if (_newWeightController.text.isNotEmpty){
                        _addEntry(int.parse(_newWeightController.text));
                        _newWeightController.clear();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.0)
                        ),
                        backgroundColor: Colors.pink[300]
                    ),
                    child: Text('Add') ,
                  )
                ],
              ),
              SizedBox(height: 24),
              Text(
                  'Journal',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)
              ),
              SizedBox(height: 16),
              Expanded(
                  child: _buildJournalList()
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _buildJournalList() {
    return ListView.builder(
      itemCount: journalEntries.length,
      itemBuilder: (context, index) {
        final entry = journalEntries[index];
        return _buildJournalEntry(
            entry['date'],
            entry['weight'],
            entry['gain'],
            entry['week'],
            context
        );
      },
    );
  }

  Widget _buildJournalEntry(String date, int weight, int gain, int week, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Text(date, style: Theme.of(context).textTheme.bodyMedium),
                SizedBox(width: 16.0),
                Text('$weight kg', style: Theme.of(context).textTheme.bodyMedium),
                SizedBox(width: 16.0),
                Text('${gain > 0 ? "+" : ""}$gain kg', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.blue)),
                SizedBox(width: 16.0),
                Text('$week', style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded,
            color: Theme.of(context).colorScheme.secondary,
            size: 20,
          ),
        ],
      ),
    );
  }
}
extension MonthNames on int {
  String get monthName {
    switch (this){
      case 1:
        return "Jan";
      case 2:
        return "Feb";
      case 3:
        return "Mar";
      case 4:
        return "Apr";
      case 5:
        return "May";
      case 6:
        return "Jun";
      case 7:
        return "Jul";
      case 8:
        return "Aug";
      case 9:
        return "Sep";
      case 10:
        return "Oct";
      case 11:
        return "Nov";
      case 12:
        return "Dec";
      default:
        return "";
    }
  }
}