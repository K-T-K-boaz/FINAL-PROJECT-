import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('About Me', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text(
              'I am Boaz Khuteka, a Communication & Media graduate from Kisii University with experience in content creation, '
              'documentary production, and media programming. I have interned at Signs TV Kenya and Scholar Media Africa, and I hold '
              'a certificate from the Kenya Film Commission. I am passionate about building user-friendly mobile apps using Flutter and Dart.'
            ),
          ],
        ),
      ),
    );
  }
}