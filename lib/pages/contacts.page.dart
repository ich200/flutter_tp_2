import 'package:flutter/material.dart';
import 'package:demo_app_2/widgets/mydrawer.widget.dart';

class ContactsPage extends StatelessWidget {
  final List<Map<String, String>> contacts = [
  {
    'name': 'Ichraq AMINE',
    'email': 'ichraq.amine@email.com',
    'phone': '+1 2025550147'
  },
  {
    'name': 'Mateo González',
    'email': 'mateo.gonzalez@correo.es',
    'phone': '+34 612345678'
  },
  {
    'name': 'Aisha Khan',
    'email': 'aisha.khan@outlook.com',
    'phone': '+44 7812345678'
  },
  {
    'name': 'Kenji Tanaka',
    'email': 'kenji.tanaka@tokyo.jp',
    'phone': '+81 901234567'
  },
  {
    'name': 'Sophia Becker',
    'email': 's.becker@berlin.de',
    'phone': '+49 1601234567'
  },
  {
    'name': 'Mohamed Farah',
    'email': 'm.farah@nairobimail.co.ke',
    'phone': '+254 712345678'
  },
  {
    'name': 'Emma Johansson',
    'email': 'emma.j@stockholm.se',
    'phone': '+46 701234567'
  },
  {
    'name': 'Carlos Mendes',
    'email': 'c.mendes@lisbon.pt',
    'phone': '+351 912345678'
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(title: const Text("Contacts")),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          final initials = contact['name']!.split(' ').map((e) => e[0]).join();

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.deepOrange,
                child: Text(
                  initials,
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              title: Text(contact['name']!),
              subtitle: Text("${contact['email']}\n${contact['phone']}"),
              isThreeLine: true,
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
              },
            ),
          );
        },
      ),
    );
  }
}
