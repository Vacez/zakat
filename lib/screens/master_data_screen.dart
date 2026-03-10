import 'package:flutter/material.dart';

class MasterDataScreen extends StatefulWidget {
  @override
  _MasterDataScreenState createState() => _MasterDataScreenState();
}

class _MasterDataScreenState extends State<MasterDataScreen> {
  String _searchPenerima = '';
  String _searchMuzakki = '';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.green[700],
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              tabs: [
                Tab(icon: Icon(Icons.people), text: 'Penerima'),
                Tab(icon: Icon(Icons.volunteer_activism), text: 'Muzakki'),
                Tab(icon: Icon(Icons.category), text: 'Jenis Zakat'),
              ],
            ),
          ),
          Expanded(
            child: Container(
              color: Colors.grey[100],
              child: TabBarView(
                children: [
                  _buildPenerimaTab(),
                  _buildMuzakkiTab(),
                  _buildTabContent("Daftar Jenis Zakat"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPenerimaTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Cari Penerima',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onChanged: (value) {
              setState(() {
                _searchPenerima = value.toLowerCase();
              });
            },
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                String name = 'Penerima ${index + 1}';
                if (!_searchPenerima.isEmpty && !name.toLowerCase().contains(_searchPenerima)) {
                  return SizedBox.shrink();
                }
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text(name),
                    subtitle: Text('Detail informasi $name'),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text(name),
                          content: Text('Ini adalah detail lengkap dari $name'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Tutup'),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMuzakkiTab() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Cari Muzakki',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onChanged: (value) {
              setState(() {
                _searchMuzakki = value.toLowerCase();
              });
            },
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                String name = 'Muzakki ${index + 1}';
                if (!_searchMuzakki.isEmpty && !name.toLowerCase().contains(_searchMuzakki)) {
                  return SizedBox.shrink();
                }
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    leading: Icon(Icons.person_outline),
                    title: Text(name),
                    subtitle: Text('Detail informasi $name'),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text(name),
                          content: Text('Ini adalah detail lengkap dari $name'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('Tutup'),
                            )
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabContent(String title) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) => Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: ListTile(
            leading: Icon(Icons.person_outline),
            title: Text('$title ${index + 1}'),
            subtitle: Text('Detail informasi $title'),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
        ),
      ),
    );
  }
}
