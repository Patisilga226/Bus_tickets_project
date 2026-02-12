import 'package:bus_ticket/features/driver/views/qr_scanner_screen.dart';
import 'package:flutter/material.dart';
import '../../../core/network/api_client.dart';

class EmployeeClientsPage extends StatefulWidget {
  @override
  State<EmployeeClientsPage> createState() => _EmployeeClientsPageState();
}

class _EmployeeClientsPageState extends State<EmployeeClientsPage> {
  List<Map<String, dynamic>> _clients = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadClients();
  }

  Future<void> _loadClients() async {
    try {
      final api = ApiService();
      final clients = await api.getClients();
      setState(() { _clients = clients; _loading = false; });
    } catch (e) {
      setState(() { _error = e.toString(); _loading = false; });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return Center(child: CircularProgressIndicator());
    if (_error != null) return Center(child: Text('Erreur: $_error'));
    return Scaffold(
      appBar: AppBar(
        leading: Icon(
          Icons.work_outline_outlined,
        ),
        title: Text('Liste des Passagers'),
        actions: [
          IconButton(
            onPressed: () => {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => QrScannerScreen()),
              ),
            },
            icon: Icon(
              Icons.qr_code_scanner_outlined,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: _clients.length,
        itemBuilder: (context, index) {
          final c = _clients[index];
          return ListTile(
            title: Text(c['client_name'] ?? 'Nom inconnu'),
            subtitle: Text('${c['bus_number'] ?? ''} • Siège ${c['seat_number'] ?? ''}'),
            trailing: Text(c['status'] ?? ''),
          );
        },
      ),
    );
  }
}

