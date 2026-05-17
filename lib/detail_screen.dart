import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final Map<String, String> student;

  const DetailScreen({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    final nama = student["nama"] ?? "-";
    final nim = student["nim"] ?? "-";
    final jurusan = student["jurusan"] ?? "-";
    final email = student["email"] ?? "-";
    final telepon = student["telepon"] ?? "-";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Mahasiswa"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nama,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            buildDetailRow("NIM", nim),
            buildDetailRow("Jurusan", jurusan),
            buildDetailRow("Email", email),
            buildDetailRow("Telepon", telepon),
          ],
        ),
      ),
    );
  }

  Widget buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(value),
        ],
      ),
    );
  }
}
