import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  final TextEditingController _controller = TextEditingController();
  int _age = 0;
  bool _loading = false;
  bool _searched = false;

  Future<void> _predictAge() async {
    final name = _controller.text.trim();
    if (name.isEmpty) return;

    setState(() {
      _loading = true;
      _searched = false;
    });

    final response = await http.get(
      Uri.parse('https://api.agify.io/?name=$name'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        _age = data['age'] ?? 0;
        _loading = false;
        _searched = true;
      });
    }
  }

  String _getStage() {
    if (_age < 30) return 'Joven';
    if (_age < 60) return 'Adulto';
    return 'Anciano';
  }

  String _getImage() {
    if (_age < 30) return 'https://cdn-icons-png.flaticon.com/512/4140/4140048.png';
    if (_age < 60) return 'https://cdn-icons-png.flaticon.com/512/4140/4140051.png';
    return 'https://cdn-icons-png.flaticon.com/512/4140/4140061.png';
  }

  Color _getColor() {
    if (_age < 30) return Colors.green;
    if (_age < 60) return Colors.orange;
    return Colors.grey;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Predictor de Edad'),
        backgroundColor: Colors.deepPurple,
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
                fillColor: Colors.grey.shade100,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loading ? null : _predictAge,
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
              'Predecir Edad',
              style: TextStyle(fontSize: 16),
            ),
            ),
            const SizedBox(height: 40),
            if (_searched) ...[
              Image.network(_getImage(), width: 150, height: 150),
              const SizedBox(height: 20),
              Text(
                '$_age años',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: _getColor(),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                decoration: BoxDecoration(
                  color: _getColor(),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _getStage(),
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}