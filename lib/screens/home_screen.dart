import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import 'medicine_screen.dart';
import 'prescription_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Smart-Medic Home'),
        actions: [
          IconButton(
            onPressed: () {
              app.clearUser(); // Sesuai AppState terbaru
              Navigator.pushReplacementNamed(context, '/login');
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome, ${app.user?.name ?? 'Guest'}',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => MedicineScreen()),
              ),
              icon: Icon(Icons.medication),
              label: Text('Manage Medicines'),
            ),
            SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => PrescriptionScreen()),
              ),
              icon: Icon(Icons.receipt_long),
              label: Text('Manage Prescriptions'),
            ),
          ],
        ),
      ),
    );
  }
}
