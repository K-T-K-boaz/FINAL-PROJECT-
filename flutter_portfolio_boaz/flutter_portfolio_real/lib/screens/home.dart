import 'package:flutter/material.dart';
import 'projects.dart';
import 'about.dart';
import 'contact.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Boaz Khuteka'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(context),
            const SizedBox(height: 20),
            const AboutSection(),
            const SizedBox(height: 20),
            const ProjectsSection(),
            const SizedBox(height: 20),
            const ContactSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 42,
              backgroundImage: AssetImage('assets/images/profile.png'),
              onBackgroundImageError: (_, __) {},
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Boaz Khuteka', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('B.A. Communication & Media • Content Creator • Flutter & Dart Enthusiast'),
                  SizedBox(height: 8),
                  Text('Kisii, Kenya • Open to work'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}