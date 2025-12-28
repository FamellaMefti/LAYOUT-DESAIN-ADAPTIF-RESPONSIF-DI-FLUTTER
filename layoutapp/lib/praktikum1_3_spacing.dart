import 'package:flutter/material.dart';

class Praktikum13Spacing extends StatefulWidget {
  const Praktikum13Spacing({super.key});

  @override
  State<Praktikum13Spacing> createState() => _Praktikum13SpacingState();
}

class _Praktikum13SpacingState extends State<Praktikum13Spacing> {
  final TextEditingController teksPertamaController = TextEditingController();
  final TextEditingController teksKeduaController = TextEditingController();

  @override
  void dispose() {
    teksPertamaController.dispose();
    teksKeduaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Praktikum 1.3 - Spacing',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '1.3 Spacing → Atur jarak dengan Padding & SizedBox',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            const Text(
              'Teks dapat diedit, dihapus, dan ditambahkan.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 20),

            // INPUT TEKS PERTAMA
            TextField(
              controller: teksPertamaController,
              decoration: InputDecoration(
                labelText: 'Teks Pertama',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    teksPertamaController.clear();
                    setState(() {});
                  },
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),

            const SizedBox(height: 16),

            // INPUT TEKS KEDUA
            TextField(
              controller: teksKeduaController,
              decoration: InputDecoration(
                labelText: 'Teks Kedua',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    teksKeduaController.clear();
                    setState(() {});
                  },
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),

            const SizedBox(height: 24),

            // HASIL TAMPILAN
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20), // Padding
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      teksPertamaController.text.isEmpty
                          ? 'Teks Pertama'
                          : teksPertamaController.text,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 20), // SizedBox
                    Text(
                      teksKeduaController.text.isEmpty
                          ? 'Teks Kedua'
                          : teksKeduaController.text,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
