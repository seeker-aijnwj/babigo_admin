
import 'package:flutter/material.dart';
import 'package:babigo_admin/app/core/themes/admin_light_theme.dart';
import '../layouts/admin_layout.dart';
import '../layouts/ugo_admin_layout.dart';
import '../demo/demo_admin_layout.dart';
import '../demo/demo_passenger.dart';
import '../demo/demo_driver.dart';

class SelectorScreen extends StatelessWidget {
  const SelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.commute, size: 120, color: Colors.grey),
                const SizedBox(height: 20),
                const Text("Gare Routière Numérique", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const Text("Sélecteur de Démonstration", style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 50),
        
                _buildDemoButton(
                  context, 
                  "👨‍💼 Banques & Invests", 
                  UGOAdminTheme.gold, 
                  Icons.assured_workload,
                  const DemoAdminLayout()
                ),
                const SizedBox(height: 20),
                _buildDemoButton(
                  context, 
                  "👨‍💼 Admin (Clean Code)", 
                  UGOAdminTheme.primaryBlue, // Vert WhatsApp
                  Icons.admin_panel_settings,
                  const AdminLayout()
                  // const UGOAdminLayout() // <--- Le nouveau fichier
                ),
                const SizedBox(height: 20),
                _buildDemoButton(
                  context, 
                  "👨‍💼 Admin (Old Code)", 
                  UGOAdminTheme.primaryBlue, // Vert WhatsApp
                  Icons.admin_panel_settings,
                  const UGOAdminLayout() // <--- Le nouveau fichier
                ),
                const SizedBox(height: 20),
                _buildDemoButton(
                  context, 
                  "🙋‍♂️ Interface Passager", 
                  const Color(0xFF008000), 
                  Icons.person,
                  const DemoPassenger()
                ),
                const SizedBox(height: 20),
                _buildDemoButton(
                  context, 
                  "🚌 Interface Conducteur", 
                  Colors.black87, 
                  Icons.drive_eta,
                  const DemoDriver()
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDemoButton(BuildContext context, String title, Color color, IconData icon, Widget screen) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => screen)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon),
            const SizedBox(width: 15),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}