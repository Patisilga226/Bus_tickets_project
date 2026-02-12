import 'package:bus_ticket/features/tickets/view/all_reservations_qr_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../models/bus_model.dart';
import '../provider/bus_provider.dart';
import 'bus_reservation.dart';

class BusResultPage extends StatefulWidget {
  const BusResultPage({super.key});

  @override
  State<BusResultPage> createState() => _BusResultPageState();
}

class _BusResultPageState extends State<BusResultPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<BusProvider>(context, listen: false).fetchBuses());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkRose.withOpacity(0.5),
      appBar: AppBar(
        leading: Icon(
          Icons.bus_alert_outlined,
          color: AppColors.white,
        ),
        backgroundColor: AppColors.darkRose.withOpacity(0.5),
        title: const Text('Our buses',style: const TextStyle(color: Colors.white),),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {},
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'Qrcode',
                child: const Icon(
                  Icons.qr_code_2_outlined,
                  color: AppColors.darkRose,
                ),
                onTap: () => {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) =>  UserQrListPage()),
                  ),
                },
              ),
              const PopupMenuItem(
                value: 'trier',
                child: Icon(
                  Icons.search,
                  color: AppColors.darkRose,
                )
              ),
            ],
            icon: Container(
              padding: const EdgeInsets.all(1),
              decoration: BoxDecoration(
                color: AppColors.darkRose,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min, // ✅ FIX CRITIQUE
                children: [
                  Icon(Icons.pageview_outlined, size: 20, color: Colors.white),
                  SizedBox(width: 4),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Consumer<BusProvider>(
        builder: (context, busProvider, _) {
          if (busProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (busProvider.error != null) {
            return Center(child: Text('Erreur: ${busProvider.error}'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: busProvider.buses.length,
            itemBuilder: (context, index) {
              final bus = busProvider.buses[index];
              return BusCard(bus: bus);
            },
          );
        }
      ),
    );
  }
}

class BusCard extends StatelessWidget {
  final Bus bus;

  const BusCard({super.key, required this.bus});

  @override
  Widget build(BuildContext context) {
    final amenities = ['wifi', 'climatiseur', 'tv'] as List<dynamic>? ?? [];
    final seatsAvailable = bus.availableSeats;
    final bool isLowAvailability = seatsAvailable < 10;
    final Color primaryColor = AppColors.darkRose;
    final String route = bus.route;
    List<String> parts = route.split('-');
    String departure = parts[0].trim();
    String arrival = parts[1].trim();


    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: Colors.grey.shade200,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// En-tête : Compagnie + Prix
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Saramaya',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: primaryColor,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [primaryColor, primaryColor.withOpacity(0.8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '${bus.price.toStringAsFixed(0)} FCFA',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// Heure de départ
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.schedule,
                    size: 20,
                    color: primaryColor,
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '{${bus.departureTime.hour.toString().padLeft(2, '0')}:${bus.departureTime.minute.toString().padLeft(2, '0')}}',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.5,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isLowAvailability ? Colors.orange.shade50 : Colors.green.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isLowAvailability ? Colors.orange.shade200 : Colors.green.shade200,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.event_seat,
                        size: 16,
                        color: isLowAvailability ? Colors.orange.shade700 : Colors.green.shade700,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '$seatsAvailable places',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isLowAvailability ? Colors.orange.shade700 : Colors.green.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Trajet avec flèche
            Stack(
              children: [
                // Ligne de séparation
                Positioned(
                  left: 20,
                  top: 12,
                  bottom: 12,
                  child: Container(
                    width: 2,
                    color: Colors.grey.shade300,
                  ),
                ),

                Column(
                  children: [
                    // Départ
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.blue.shade500,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Text(
                            departure,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Arrivée
                    Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.red.shade500,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: Text(
                            arrival,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            /// Commodités
            if (amenities.isNotEmpty) ...[
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: amenities.map<Widget>((amenity) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getAmenityIcon(amenity.toString()),
                          size: 14,
                          color: Colors.grey.shade600,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          amenity.toString(),
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],

            /// Bouton de réservation
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ReservationPage(bus: bus),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                  shadowColor: Colors.transparent,
                ),
                child: const Text(
                  'Réserver maintenant',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Fonction utilitaire pour obtenir l'icône appropriée pour chaque commodité
  IconData _getAmenityIcon(String amenity) {
    final Map<String, IconData> amenityIcons = {
      'WiFi': Icons.wifi,
      'Climatisé': Icons.ac_unit,
      'WC': Icons.wc,
      'Prises': Icons.power,
      'Boisson': Icons.local_cafe,
      'Snack': Icons.fastfood,
      'Bagage': Icons.luggage,
      'TV': Icons.tv,
    };

    return amenityIcons[amenity] ?? Icons.check_circle;
  }
}