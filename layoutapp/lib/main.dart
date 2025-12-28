import 'package:flutter/material.dart';
import 'praktikum1_1_column.dart';
import 'praktikum1_2_row.dart';
import 'praktikum1_3_spacing.dart';
import 'praktikum1_4_container.dart';
import 'praktikum1_5_expanded.dart';
import 'praktikum1_6_mini_project.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MenuPraktikum(),
    );
  }
}

class MenuPraktikum extends StatelessWidget {
  const MenuPraktikum({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu Praktikum Layout'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildMenuCard(
            context,
            '1.1 Column',
            'Layout Vertikal',
            Icons.view_agenda,
            Colors.red,
            const Praktikum11Column(),
          ),
          _buildMenuCard(
            context,
            '1.2 Row',
            'Layout Horizontal',
            Icons.view_week,
            Colors.orange,
            const Praktikum12Row(),
          ),
          _buildMenuCard(
            context,
            '1.3 Spacing',
            'Padding & SizedBox',
            Icons.space_bar,
            Colors.green,
            const Praktikum13Spacing(),
          ),
          _buildMenuCard(
            context,
            '1.4 Container',
            'Box Layout',
            Icons.crop_square,
            Colors.blue,
            const Praktikum14Container(),
          ),
          _buildMenuCard(
            context,
            '1.5 Expanded',
            'Pembagian Ruang',
            Icons.pie_chart,
            Colors.purple,
            const Praktikum15Expanded(),
          ),
          _buildMenuCard(
            context,
            '1.6 Mini Project',
            'Form Sederhana',
            Icons.assignment,
            Colors.teal,
            const Praktikum16MiniProject(),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 30),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },
      ),
    );
  }
}