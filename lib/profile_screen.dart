import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
        backgroundColor: const Color.fromARGB(255, 210, 112, 194),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            const CircleAvatar(radius: 45, child: Icon(Icons.person, size: 50)),

            const SizedBox(height: 10),

            const Text(
              "Admin Kampus",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const Text("Administrator Sistem"),

            const SizedBox(height: 20),

            profileTile(Icons.email, "admin@unigha.ac.id"),

            profileTile(Icons.location_on, "Universitas Jabal Ghafur"),

            profileTile(Icons.school, "Teknik Informatika"),

            profileTile(Icons.phone, "(021) 555-1234"),

            const Spacer(),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),

                onPressed: () {},

                child: const Text("Keluar"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget profileTile(IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),

        title: Text(title),
      ),
    );
  }
}
