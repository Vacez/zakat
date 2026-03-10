import 'package:flutter/material.dart';

class PembayaranZakatScreen extends StatefulWidget {
  @override
  State<PembayaranZakatScreen> createState() => _PembayaranZakatScreenState();
}

class _PembayaranZakatScreenState extends State<PembayaranZakatScreen> {
  final _namaController = TextEditingController();
  final _jumlahController = TextEditingController();
  String? _selectedJenisZakat;
  String? _selectedMetodePembayaran;
  
  final List<String> _jenisZakatList = [
    'Zakat Fitrah',
    'Zakat Maal',
    'Zakat Profesi',
    'Zakat Perdagangan',
  ];

  final List<String> _metodePembayaranList = [
    'Transfer Bank',
    'E-Wallet (OVO/GoPay/Dana)',
    'Tunai',
  ];

  void _bayarZakat() {
    if (_namaController.text.isEmpty || 
        _jumlahController.text.isEmpty ||
        _selectedJenisZakat == null ||
        _selectedMetodePembayaran == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Mohon lengkapi semua field!'),
          backgroundColor: Colors.red[600],
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Konfirmasi Pembayaran'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nama: ${_namaController.text}'),
            Text('Jenis Zakat: $_selectedJenisZakat'),
            Text('Jumlah: Rp ${_jumlahController.text}'),
            Text('Metode: $_selectedMetodePembayaran'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Pembayaran zakat berhasil! Terima kasih atas kebaikan Anda.'),
                  backgroundColor: Colors.green[600],
                  duration: Duration(seconds: 3),
                ),
              );
              _resetForm();
            },
            child: Text('Bayar'),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    _namaController.clear();
    _jumlahController.clear();
    setState(() {
      _selectedJenisZakat = null;
      _selectedMetodePembayaran = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Icon(Icons.volunteer_activism, size: 48, color: Colors.green[600]),
                    SizedBox(height: 8),
                    Text(
                      'Pembayaran Zakat',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.green[800],
                      ),
                    ),
                    Text(
                      'Mudahkanlah rezeki dengan berzakat',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    TextField(
                      controller: _namaController,
                      decoration: InputDecoration(
                        labelText: 'Nama Lengkap',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: Icon(Icons.person),
                      ),
                    ),
                    SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedJenisZakat,
                      decoration: InputDecoration(
                        labelText: 'Jenis Zakat',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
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
                    SizedBox(height: 16),
                    TextField(
                      controller: _jumlahController,
                      decoration: InputDecoration(
                        labelText: 'Jumlah Zakat (Rp)',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: Icon(Icons.monetization_on),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: _selectedMetodePembayaran,
                      decoration: InputDecoration(
                        labelText: 'Metode Pembayaran',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        prefixIcon: Icon(Icons.payment),
                      ),
                      items: _metodePembayaranList.map((metode) {
                        return DropdownMenuItem(
                          value: metode,
                          child: Text(metode),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedMetodePembayaran = value;
                        });
                      },
                    ),
                    SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: _bayarZakat,
                      icon: Icon(Icons.send),
                      label: Text('Bayar Zakat'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(vertical: 16),
                        textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Icon(Icons.info_outline, color: Colors.blue[700]),
                    SizedBox(height: 8),
                    Text(
                      'Kalkulator Zakat',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue[800],
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Zakat Fitrah: Rp 35.000/orang\nZakat Maal: 2.5% dari harta yang memenuhi nisab',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.blue[700],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Riwayat Pembayaran Screen
class RiwayatPembayaranScreen extends StatelessWidget {
  final List<Map<String, dynamic>> _riwayatPembayaran = [
    {
      'tanggal': '15 Juni 2025',
      'jenis': 'Zakat Fitrah',
      'jumlah': 'Rp 35.000',
      'status': 'Berhasil',
    },
    {
      'tanggal': '10 Mei 2025',
      'jenis': 'Zakat Maal',
      'jumlah': 'Rp 500.000',
      'status': 'Berhasil',
    },
    {
      'tanggal': '20 April 2025',
      'jenis': 'Zakat Profesi',
      'jumlah': 'Rp 150.000',
      'status': 'Berhasil',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Icon(Icons.history, size: 48, color: Colors.green[600]),
                  SizedBox(height: 8),
                  Text(
                    'Riwayat Pembayaran',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green[800],
                    ),
                  ),
                  Text(
                    'Catatan zakat yang telah dibayar',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: _riwayatPembayaran.length,
              itemBuilder: (context, index) {
                final item = _riwayatPembayaran[index];
                return Card(
                  elevation: 3,
                  margin: EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.green[100],
                      child: Icon(Icons.check_circle, color: Colors.green[600]),
                    ),
                    title: Text(
                      item['jenis'],
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(item['tanggal']),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          item['jumlah'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green[700],
                          ),
                        ),
                        Text(
                          item['status'],
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}