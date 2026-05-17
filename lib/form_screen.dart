import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  final Function(Map<String, String>) onSave;

  const FormScreen({super.key, required this.onSave});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController nimController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController teleponController = TextEditingController();
  String? selectedJurusan;

  final List<String> jurusanOptions = [
    "Teknik Informatika",
    "Sistem Informasi",
    "Ilmu Komputer",
    "Manajemen Informatika",
  ];

  void simpanData() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedJurusan == null || selectedJurusan!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Pilih jurusan terlebih dahulu")),
      );
      return;
    }

    widget.onSave({
      "nama": namaController.text,
      "nim": nimController.text,
      "jurusan": selectedJurusan!,
      "email": emailController.text,
      "telepon": teleponController.text,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Data berhasil disimpan")),
    );

    resetForm();
  }

  void resetForm() {
    namaController.clear();
    nimController.clear();
    emailController.clear();
    teleponController.clear();
    setState(() {
      selectedJurusan = null;
    });
    _formKey.currentState?.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pendaftaran Mahasiswa"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                buildTextField(
                  label: "Nama Lengkap",
                  controller: namaController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Nama tidak boleh kosong";
                    }
                    return null;
                  },
                ),
                buildTextField(
                  label: "NIM",
                  controller: nimController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "NIM tidak boleh kosong";
                    }
                    if (RegExp(r'[^0-9]').hasMatch(value)) {
                      return "NIM hanya boleh angka";
                    }
                    return null;
                  },
                ),
                buildTextField(
                  label: "Email",
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: DropdownButtonFormField<String>(
                    initialValue: selectedJurusan,
                    decoration: InputDecoration(
                      labelText: "Jurusan",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    items: jurusanOptions
                        .map(
                          (jurusan) => DropdownMenuItem(
                            value: jurusan,
                            child: Text(jurusan),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedJurusan = value;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Pilih jurusan";
                      }
                      return null;
                    },
                  ),
                ),
                buildTextField(
                  label: "No. Telepon",
                  controller: teleponController,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: simpanData,
                    child: const Text("SIMPAN DATA"),
                  ),
                ),
                TextButton(
                    onPressed: resetForm, child: const Text("Reset Form")),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}
