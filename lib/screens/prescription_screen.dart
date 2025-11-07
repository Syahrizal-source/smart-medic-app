import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/prescription.dart';

class PrescriptionScreen extends StatefulWidget {
  @override
  _PrescriptionScreenState createState() => _PrescriptionScreenState();
}

class _PrescriptionScreenState extends State<PrescriptionScreen> {
  final ApiService api = ApiService();
  late Future<List<Prescription>> prescriptions;

  @override
  void initState() {
    super.initState();
    prescriptions = api.getPrescriptions();
  }

  void refresh() => setState(() => prescriptions = api.getPrescriptions());

  Future<void> showAdd() async {
    final userIdCtl = TextEditingController();
    final medIdCtl = TextEditingController();
    final dosageCtl = TextEditingController();

    final res = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Add Prescription'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: userIdCtl,
              decoration: InputDecoration(labelText: 'User ID (patient)'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: medIdCtl,
              decoration: InputDecoration(labelText: 'Medicine ID'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: dosageCtl,
              decoration: InputDecoration(labelText: 'Dosage'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              final data = {
                'user_id': int.tryParse(userIdCtl.text) ?? 0,
                'medicine_id': int.tryParse(medIdCtl.text) ?? 0,
                'dosage': dosageCtl.text,
              };
              await api.addPrescription(data);
              Navigator.pop(context, true);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );

    if (res == true) refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Prescriptions')),
      floatingActionButton: FloatingActionButton(
        onPressed: showAdd,
        child: Icon(Icons.add),
      ),
      body: FutureBuilder<List<Prescription>>(
        future: prescriptions,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snapshot.hasError)
            return Center(child: Text('Error: ${snapshot.error}'));
          final list = snapshot.data ?? [];
          if (list.isEmpty) return Center(child: Text('No prescriptions'));
          return RefreshIndicator(
            onRefresh: () async => refresh(),
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (_, i) {
                final p = list[i];
                return ListTile(
                  title: Text('${p.medicine} for ${p.patient}'),
                  subtitle: Text('${p.dosage}\n${p.createdAt}'),
                  isThreeLine: true,
                );
              },
            ),
          );
        },
      ),
    );
  }
}
