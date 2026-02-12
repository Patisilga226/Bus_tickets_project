import 'package:flutter/material.dart';
import 'dart:convert';
import '../../../core/network/api_client.dart';
import '../helper/qr_code_helper.dart';

class UserQrListPage extends StatefulWidget {
  const UserQrListPage({super.key});

  @override
  State<UserQrListPage> createState() => _UserQrListPageState();
}

class _UserQrListPageState extends State<UserQrListPage> {
  List<Map<String, dynamic>> _reservations = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadReservations();
  }

  Future<void> _loadReservations() async {
    try {
      final api = ApiService();
      final res = await api.getUserReservations();
      setState(() { _reservations = res; _loading = false; });
    } catch (e) {
      setState(() { _error = e.toString(); _loading = false; });
    }
  }

  void _showQrCode(Map<String, dynamic> reservation) {
    final dataUrl = reservation['qr_code'] as String?;
    if (dataUrl == null) return;

    final parts = dataUrl.split(',');
    final base64Part = parts.length > 1 ? parts.sublist(1).join(',') : parts[0];
    final bytes = base64Decode(base64Part);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('${reservation['bus_number']} - ${reservation['route']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.memory(bytes, width: 250, height: 250),
            SizedBox(height: 12),
            Text('Siège: ${reservation['seat_number']}'),
            Text('Valide jusqu\'à: ${QrCodeHelper.formatDateTime(reservation['qr_valid_until'])}'),
          ],
        ),
        actions: [ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('Fermer'))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) return Scaffold(body: Center(child: CircularProgressIndicator()));
    if (_error != null) return Scaffold(body: Center(child: Text('Erreur: $_error')));

    // Filtrer les QR valides et trier par date (plus récent d'abord)
    final validQrs = _reservations
        .where((r) => QrCodeHelper.isQrValid(r))
        .toList()
      ..sort((a, b) {
        final aDate = a['created_at'] != null ? DateTime.parse(a['created_at']) : DateTime(1970);
        final bDate = b['created_at'] != null ? DateTime.parse(b['created_at']) : DateTime(1970);
        return bDate.compareTo(aDate); // Plus récent d'abord
      });

    if (validQrs.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Mes codes QR')),
        body: const Center(child: Text('Aucun code QR valide')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Mes codes QR')),
      body: ListView.builder(
        itemCount: validQrs.length,
        itemBuilder: (context, index) {
          final res = validQrs[index];
          final isValid = QrCodeHelper.isQrValid(res);
          return Card(
            margin: const EdgeInsets.all(4),
            color: isValid ? Colors.green.shade50 : Colors.grey.shade100,
            child: ListTile(
              // Utilisation de isThreeLine pour mieux gérer l'espace vertical du subtitle
              isThreeLine: true,
              title: Text('${res['bus_number']} - ${res['route']}'),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Siège: ${res['seat_number']}'),
                  Text('Créée: ${QrCodeHelper.formatDateTime(res['created_at'])}'),
                  Text(
                    'Valide jusqu\'à: ${QrCodeHelper.formatDateTime(res['qr_valid_until'])}',
                    style: TextStyle(
                      color: isValid ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              // On contraint la largeur du trailing pour éviter l'erreur de layout
              trailing: SizedBox(
                width: 90,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: isValid
                      ? ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                    onPressed: () => _showQrCode(res),
                    child: const Text('Voir QR', style: TextStyle(fontSize: 12)),
                  )
                      : const Text('Expiré', style: TextStyle(color: Colors.red)),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}