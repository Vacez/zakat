import 'package:flutter/material.dart';

class LaporanScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Laporan Penyaluran", style: Theme.of(context).textTheme.titleLarge),
          SizedBox(height: 16),
          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: Icon(Icons.pie_chart, color: Colors.green[700]),
              title: Text('Total Penyaluran'),
              subtitle: Text('Rp 50.000.000'),
            ),
          ),
          SizedBox(height: 12),
          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              leading: Icon(Icons.people, color: Colors.orange[700]),
              title: Text('Jumlah Penerima'),
              subtitle: Text('120 orang'),
            ),
          ),
        ],
      ),
    );
  }
}
