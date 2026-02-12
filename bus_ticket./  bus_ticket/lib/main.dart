import 'package:bus_ticket/core/config/theme/theme_config.dart';
import 'package:bus_ticket/core/widgets/splash_view.dart';
import 'package:bus_ticket/features/booking/provider/reservation_provider.dart';
import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'features/auth/provider/auth_provider.dart';
import 'features/booking/provider/bus_provider.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  // Assurez-vous que les widgets sont liés et que l'environnement est initialisé
  WidgetsFlutterBinding.ensureInitialized();

  // Initialise les données de format de date pour la locale française.
  // Vous pouvez spécifier une locale spécifique, ou utiliser la locale par défaut.
  await initializeDateFormatting('fr_FR', null);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => BusProvider()),
        ChangeNotifierProvider(create: (_) => ReservationProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: appTheme(),
        home: SplashScreen(),
      ),
    );
  }
}