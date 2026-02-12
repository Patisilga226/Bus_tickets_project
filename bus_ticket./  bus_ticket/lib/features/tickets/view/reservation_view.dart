import 'dart:convert';
import 'dart:typed_data';
import 'package:bus_ticket/features/booking/views/bus_result_page.dart';
import 'package:flutter/material.dart';

class ReservationQrPage extends StatefulWidget {
  final int reservationId;
  final String qrCodeData; // Ajout de la donnée QR reçue lors de la création

  const ReservationQrPage({
    required this.reservationId,
    required this.qrCodeData,
    super.key
  });

  @override
  State<ReservationQrPage> createState() => _ReservationQrPageState();
}

class _ReservationQrPageState extends State<ReservationQrPage> {
  Uint8List? _qrBytes;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _processQrData();
  }

  void _processQrData() {
    try {
      if (widget.qrCodeData.isEmpty) {
        throw Exception("Données QR vides");
      }

      // Extraction de la base64 (on enlève 'data:image/png;base64,')
      final parts = widget.qrCodeData.split(',');
      final base64Part = parts.length > 1 ? parts[1] : parts[0];

      setState(() {
        _qrBytes = base64Decode(base64Part.trim());
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = "Erreur de décodage: $e";
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const BusResultPage()),
                    (route) => false, // Supprime toutes les routes précédentes
              ); // Ou autre action
            },
          ),
        title: const Text('Mon Ticket')
      ),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : _error != null
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.red, size: 60),
            Text('Erreur : $_error'),
          ],
        )
            : Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Réservation N° ${widget.reservationId}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.memory(
                _qrBytes!,
                width: 280,
                height: 280,
                fit: BoxFit.contain,
              ),
            ),
          ],
        ),
      ),
    );
  }
}