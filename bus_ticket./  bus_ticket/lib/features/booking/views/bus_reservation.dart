import 'package:bus_ticket/features/booking/models/bus_model.dart';
import 'package:bus_ticket/features/booking/provider/reservation_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../tickets/view/reservation_view.dart';

class ReservationPage extends StatefulWidget {
  final Bus bus;

  const ReservationPage({super.key, required this.bus});

  @override
  State<ReservationPage> createState() => _ReservationPageState();
}

class _ReservationPageState extends State<ReservationPage> {
  void _handleReservation() {
    final reservationProvider = Provider.of<ReservationProvider>(context, listen: false);

    reservationProvider.createReservation(
      busId: widget.bus.id,
    ).then((result) {
      // Vérification de la structure : { reservation: { id: ..., qr_code: ... } }
      if (result != null && result['reservation'] != null) {

        final int resId = int.tryParse(result['reservation']['id'].toString()) ?? 0;
        final String qrData = result['reservation']['qr_code'] ?? "";

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ReservationQrPage(
              reservationId: resId,
              qrCodeData: qrData, // ON PASSE LE QR ICI
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final String route = widget.bus.route;
    List<String> parts = route.split('-');
    String departur = parts[0].trim();
    String arriva = parts[1].trim();
    final String companyName = 'Saramaya';
    final String departureTime = widget.bus.departureTime.toString();
    final String departureDate = widget.bus.departureTime.toString();
    final String departure = departur;
    final String arrival = arriva;
    final double price = widget.bus.price;

    // Calcul de l'heure limite de paiement (1h avant le départ)
    final DateTime now = DateTime.now();
    final List<String> timeParts = departureTime.split(':');
    final int departureHour = int.tryParse(timeParts[0]) ?? 0;
    final int departureMinute = int.tryParse(timeParts[1]) ?? 0;

    // Initialisation par défaut pour éviter le crash
    DateTime departureDateTime = now;
    String formattedDepartureDate = departureDate;

    // Parse la date de départ de façon sécurisée
    final List<String> dateParts = departureDate.split('/');

    if (dateParts.length >= 3) {
      departureDateTime = DateTime(
        int.tryParse(dateParts[2]) ?? now.year,
        int.tryParse(dateParts[1]) ?? now.month,
        int.tryParse(dateParts[0]) ?? now.day,
        departureHour,
        departureMinute,
      );
      formattedDepartureDate = "${dateParts[0]}/${dateParts[1]}/${dateParts[2]}";
    } else {
      // Si le format n'est pas bon (ex: 2024-05-10), on essaie un autre parse ou on reste sur 'now'
      departureDateTime = DateTime.tryParse(departureDate) ?? now;
    }

    // Heure limite = 1h avant le départ
    final DateTime paymentDeadline = departureDateTime.subtract(const Duration(hours: 1));
    final String formattedDeadline = "${paymentDeadline.hour.toString().padLeft(2, '0')}:${paymentDeadline.minute.toString().padLeft(2, '0')}";

    return Scaffold(
      appBar: AppBar(
        title: const Text('Réservation'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // En-tête
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          companyName,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.green.shade200),
                          ),
                          child: const Row(
                            children: [
                              Icon(Icons.check_circle, size: 16, color: Colors.green),
                              SizedBox(width: 4),
                              Text(
                                'Places disponibles',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.green,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    // Trajet
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.circle, size: 8, color: Colors.white),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Départ',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                        Text(
                                          departure,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              Padding(
                                padding: const EdgeInsets.only(left: 11),
                                child: Container(
                                  height: 20,
                                  width: 2,
                                  color: Colors.grey.shade300,
                                ),
                              ),

                              Row(
                                children: [
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.circle, size: 8, color: Colors.white),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Arrivée',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                        Text(
                                          arrival,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Informations date et heure
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              const Icon(Icons.calendar_today, size: 24, color: Colors.blue),
                              const SizedBox(height: 8),
                              Text(
                                'Date',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              Text(
                                formattedDepartureDate,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          Column(
                            children: [
                              const Icon(Icons.access_time, size: 24, color: Colors.blue),
                              const SizedBox(height: 8),
                              Text(
                                'Heure',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              Text(
                                departureTime,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),

                          Column(
                            children: [
                              const Icon(Icons.timer, size: 24, color: Colors.orange),
                              const SizedBox(height: 8),
                              Text(
                                'Paiement',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              Text(
                                formattedDeadline,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orange,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Section informations importantes
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Colors.orange.shade100, width: 1),
              ),
              color: Colors.orange.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.warning_amber, color: Colors.orange, size: 24),
                        const SizedBox(width: 12),
                        const Text(
                          'Important',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Text(
                      '⏰ Délai de paiement',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 8),

                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade800,
                          height: 1.5,
                        ),
                        children: [
                          const TextSpan(text: 'Vous devez effectuer le paiement avant '),
                          TextSpan(
                            text: '$formattedDeadline ',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          const TextSpan(text: 'soit 1 heure avant le départ à '),
                          TextSpan(
                            text: '$departureTime',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const TextSpan(text: '.'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      '⚠️ Sanction en cas de retard',
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 8),

                    RichText(
                      text: TextSpan(
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade800,
                          height: 1.5,
                        ),
                        children: [
                          const TextSpan(text: 'Si le paiement n\'est pas effectué avant l\'heure limite, une pénalité de '),
                          TextSpan(
                            text: '100 FCFA ',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                          const TextSpan(text: 'sera appliquée en plus du prix du billet.'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Cette pénalité sert à couvrir les frais administratifs liés à la gestion des réservations non finalisées.',
                      style: TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Section récapitulative du prix
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Récapitulatif de paiement',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Prix du billet'),
                        Text(
                          '$price FCFA',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Pénalité possible*',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        Text(
                          '100 FCFA',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),

                    const Divider(height: 24),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total à payer',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '$price FCFA',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Text(
                      '* Applicable uniquement en cas de retard de paiement',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade600,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // Boutons d'action
            Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      // Logique de paiement
                      _handleReservation();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Payer maintenant',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      side: const BorderSide(color: Colors.grey),
                    ),
                    child: const Text(
                      'Retour',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}