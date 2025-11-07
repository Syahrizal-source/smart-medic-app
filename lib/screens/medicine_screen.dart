import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/medicine.dart';

class MedicineScreen extends StatefulWidget {
  @override
  _MedicineScreenState createState() => _MedicineScreenState();
}

class _MedicineScreenState extends State<MedicineScreen> {
  final ApiService api = ApiService();
  late Future<List<Medicine>> medicines;

  @override
  void initState() {
    super.initState();
    medicines = api.getMedicines();
  }

  void refresh() => setState(() => medicines = api.getMedicines());

  Future<void> showAddEdit({Medicine? medicine}) async {
    final nameCtl = TextEditingController(text: medicine?.name ?? '');
    final typeCtl = TextEditingController(text: medicine?.type ?? '');
    final stockCtl = TextEditingController(
      text: medicine?.stock.toString() ?? '',
    );

    final res = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(medicine == null ? 'Add Medicine' : 'Edit Medicine'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtl,
              decoration: InputDecoration(labelText: 'Name'),
            ),
            TextField(
              controller: typeCtl,
              decoration: InputDecoration(labelText: 'Type'),
            ),
            TextField(
              controller: stockCtl,
              decoration: InputDecoration(labelText: 'Stock'),
              keyboardType: TextInputType.number,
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
                'id': medicine?.id,
                'name': nameCtl.text,
                'type': typeCtl.text,
                'stock': int.tryParse(stockCtl.text) ?? 0,
              };
              if (medicine == null) {
                await api.addMedicine(data);
              } else {
                await api.updateMedicine(data);
              }
              Navigator.pop(context, true);
            },
            child: Text('Save'),
          ),
        ],
      ),
    );

    if (res == true) refresh();
  }

  void deleteMedicine(int id) async {
    await api.deleteMedicine(id);
    refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Medicines')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAddEdit(),
        child: Icon(Icons.add),
      ),
      body: FutureBuilder<List<Medicine>>(
        future: medicines,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());
          if (snapshot.hasError)
            return Center(child: Text('Error: ${snapshot.error}'));
          final list = snapshot.data ?? [];
          if (list.isEmpty) return Center(child: Text('No medicines'));
          return RefreshIndicator(
            onRefresh: () async => refresh(),
            child: ListView.builder(
              itemCount: list.length,
              itemBuilder: (_, i) {
                final m = list[i];
                return ListTile(
                  title: Text(m.name),
                  subtitle: Text('Type: ${m.type}, Stock: ${m.stock}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: Icon(Icons.edit),
                        onPressed: () => showAddEdit(medicine: m),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete),
                        onPressed: () => deleteMedicine(m.id),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
