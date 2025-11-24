import 'package:flutter/material.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({Key? key}) : super(key: key);

  final List<Map<String, String>> _projects = const [
    {
      'title': 'Waste Management Project (Kisii U.)',
      'desc': 'Community-focused initiative to coordinate waste collection and recycling around Kisii University campus.'
    },
    {
      'title': 'Graduation Documentary (2024)',
      'desc': 'Documentary production showcasing Kisii University graduation ceremony and related features.'
    },
    {
      'title': 'Notes & Tasks Flutter App',
      'desc': 'A simple notes and task manager with local storage, demonstrating Flutter UI and local persistence.'
    },
    {
      'title': 'Feature Stories (Signs Media)',
      'desc': 'Produced feature stories covering business, education, and campus security during practicum.'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Selected Projects', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ..._projects.map((p) => ListTile(
              title: Text(p['title']!),
              subtitle: Text(p['desc']!),
              trailing: const Icon(Icons.open_in_new),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Open details on GitHub/Live demo')));
              },
            )).toList(),
          ],
        ),
      ),
    );
  }
}