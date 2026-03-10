import 'package:flutter/material.dart';

class PenyaluranScreen extends StatefulWidget {
  @override
  State<PenyaluranScreen> createState() => _PenyaluranScreenState();
}

class _PenyaluranScreenState extends State<PenyaluranScreen> {
  String? _selectedJenisZakat;
  final List<String> _jenisZakatList = [
    'Fitrah - Beras',
    'Fitrah - Uang',
    'Zakat Maal',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Form Penyaluran Zakat",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),

                // Nama Penerima
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Nama Penerima',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 12),

                // Jenis Zakat Dropdown
                DropdownButtonFormField<String>(
                  value: _selectedJenisZakat,
                  decoration: InputDecoration(
                    labelText: 'Jenis Zakat',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.category),
                  ),
                  items: _jenisZakatList.map((jenis) {
                    return DropdownMenuItem(
                      value: jenis,
                      child: Text(jenis),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedJenisZakat = value;
                    });
                  },
                ),
                const SizedBox(height: 12),

                // Jumlah Zakat
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Jumlah Zakat',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.monetization_on),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 20),

                // Tombol Kirim
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Data berhasil dikirim!')),
                    );
                  },
                  icon: const Icon(Icons.send),
                  label: const Text('Kirim'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[700],
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
