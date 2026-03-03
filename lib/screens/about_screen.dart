import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Acerca de'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 80,
              backgroundImage: AssetImage('assets/images/foto_perfil.jpg'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Karla Virgil',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Desarrolladora Flutter',
              style: TextStyle(
                fontSize: 18,
                color: Colors.deepPurple,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Estudiante de Desarrollo de Software',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            const Divider(),
            const SizedBox(height: 20),
            const Text(
              'Contacto',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            _contactCard(
              icon: Icons.email,
              label: 'Email',
              value: 'karlabencosme14@gmail.com',
              color: Colors.red,
              onTap: () => _launchUrl('mailto:karlabencosme14@gmail.com'),
            ),
            _contactCard(
              icon: Icons.phone,
              label: 'Teléfono',
              value: '+1 (849) 881-2443',
              color: Colors.green,
              onTap: () => _launchUrl('tel:+18498812443'),
            ),
            _contactCard(
              icon: Icons.link,
              label: 'LinkedIn',
              value: 'https://www.linkedin.com/in/karla-virgil/',
              color: Colors.blue,
              onTap: () => _launchUrl('https://www.linkedin.com/in/karla-virgil/'),
            ),
            _contactCard(
              icon: Icons.code,
              label: 'GitHub',
              value: 'https://github.com/karla-stack',
              color: Colors.black,
              onTap: () => _launchUrl('https://github.com/karla-stack'),
            ),
            const SizedBox(height: 30),
            const Divider(),
            const SizedBox(height: 20),
            const Text(
              'Sobre esta App',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'ToolBox App es una aplicación desarrollada en Flutter que integra múltiples APIs para ofrecer herramientas útiles como predicción de género, edad, búsqueda de universidades, clima, Pokémon y noticias.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _contactCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14),
        onTap: onTap,
      ),
    );
  }
}