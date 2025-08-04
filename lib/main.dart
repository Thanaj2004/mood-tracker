import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MoodTrackerApp());
}

class MoodTrackerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mood Tracker',
      theme: ThemeData(primarySwatch: Colors.teal),
      home: MoodHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MoodHomePage extends StatefulWidget {
  @override
  _MoodHomePageState createState() => _MoodHomePageState();
}

class _MoodHomePageState extends State<MoodHomePage> {
  String _selectedMood = '';
  String _savedMood = '';

  @override
  void initState() {
    super.initState();
    _loadMood();
  }

  void _loadMood() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _savedMood = prefs.getString('mood') ?? '';
    });
  }

  void _saveMood(String mood) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('mood', mood);
    setState(() {
      _savedMood = mood;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Mood Tracker')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text("How are you feeling today?",
                style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _moodButton("😊"),
                _moodButton("😐"),
                _moodButton("😢"),
              ],
            ),
            SizedBox(height: 40),
            Text(
              _savedMood.isNotEmpty
                  ? "Last saved mood: $_savedMood"
                  : "No mood saved yet",
              style: TextStyle(fontSize: 18),
            )
          ],
        ),
      ),
    );
  }

  Widget _moodButton(String emoji) {
    return ElevatedButton(
      onPressed: () => _saveMood(emoji),
      child: Text(emoji, style: TextStyle(fontSize: 24)),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.all(16),
        shape: CircleBorder(),
        backgroundColor: Colors.teal[200],
      ),
    );
  }
}


