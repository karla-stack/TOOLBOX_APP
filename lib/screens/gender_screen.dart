import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
  final TextEditingController _controller = TextEditingController();
  String _gender = '';
  double _probability = 0;
  bool _loading = false;
  bool _searched = false;

  Future<void> _predictGender() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;

    setState(() {
      _loading = true;
      _searched = false;
    });

    final response = await http.get(
      Uri.parse('https://api.genderize.io/?name=$name'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        _gender = data['gender'] ?? 'unknown';
        _probability = (data['probability'] ?? 0).toDouble();
        _loading = false;
        _searched = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Color bgColor = _searched
        ? (_gender == 'male' ? Colors.blue.shade100 : Colors.pink.shade100)
        : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('Predictor de Género'),
        backgroundColor: _searched
            ? (_gender == 'male' ? Colors.blue : Colors.pink)
            : Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Escribe un nombre',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : _predictGender,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: _loading
                  ? const CircularProgressIndicator(color: Colors.white)
          : const Text(
              'Predecir Genero',
              style: TextStyle(fontSize: 16),
            ),
            ),
            const SizedBox(height: 40),
            if (_searched) ...[
              Icon(
                _gender == 'male' ? Icons.male : Icons.female,
                size: 100,
                color: _gender == 'male' ? Colors.blue : Colors.pink,
              ),
              const SizedBox(height: 16),
              Text(
                _gender == 'male' ? '👦 Masculino' : '👧 Femenino',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: _gender == 'male' ? Colors.blue : Colors.pink,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Probabilidad: ${(_probability * 100).toStringAsFixed(1)}%',
                style: const TextStyle(fontSize: 18, color: Colors.black54),
              ),
            ],
          ],
        ),
      ),
    );
  }
}