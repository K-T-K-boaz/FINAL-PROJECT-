import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({Key? key}) : super(key: key);

  final String _email = 'khutekaboaz@gmail.com';
  final String _phone = '+254721306671';

  void _launchEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: _email,
      queryParameters: {'subject': 'Portfolio Contact'}
    );
    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    }
  }

  void _launchPhone() async {
    final Uri telUri = Uri(scheme: 'tel', path: _phone);
    if (await canLaunchUrl(telUri)) {
      await launchUrl(telUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Contact', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Email: $_email'),
            const SizedBox(height: 8),
            Text('Phone: $_phone'),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _launchEmail,
              icon: const Icon(Icons.email),
              label: const Text('Send Email'),
            ),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _launchPhone,
              icon: const Icon(Icons.phone),
              label: const Text('Call'),
            ),
            const SizedBox(height: 8),
            const Text('Social: Your social pages are online — add links in GitHub README or app settings.'),
          ],
        ),
      ),
    );
  }
}