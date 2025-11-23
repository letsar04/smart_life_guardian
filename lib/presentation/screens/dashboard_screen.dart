import 'package:flutter/material.dart';
import 'package:smartlife_guardian/presentation/widgets/rounded_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SmartLife Guardian'),
        centerTitle: false,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Color(0xFFD4AF37),
              radius: 18,
              child: Icon(Icons.person, color: Colors.black),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              RoundedCard(title: "Today's Briefing", height: 130),
              SizedBox(height: 14),

              RoundedCard(title: "Tasks Overview", height: 170),
              SizedBox(height: 14),

              RoundedCard(title: "Security Status", height: 120),
              SizedBox(height: 14),

              RoundedCard(title: "AI Suggestion", height: 100),
              SizedBox(height: 14),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (i) {
          switch (i) {
            case 1: Navigator.pushNamed(context, '/tasks'); break;
            case 2: Navigator.pushNamed(context, '/vault'); break;
            case 3: Navigator.pushNamed(context, '/settings'); break;
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.lock), label: 'Vault'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
