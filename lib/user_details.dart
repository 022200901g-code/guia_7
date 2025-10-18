import 'package:flutter/material.dart';

class UserDetailsPage extends StatelessWidget {
  final Map<String, dynamic> user;

  const UserDetailsPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final name = user['name'];
    final email = user['email'];
    final phone = user['phone'];
    final company = user['company']?['name'] ?? 'Sin empresa';
    final address = user['address']?['city'] ?? 'Sin dirección';

    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.person, size: 100, color: Colors.indigo),
            const SizedBox(height: 20),
            Text('📧 Email: $email', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('📱 Teléfono: $phone', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('🏢 Empresa: $company', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('📍 Ciudad: $address', style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
