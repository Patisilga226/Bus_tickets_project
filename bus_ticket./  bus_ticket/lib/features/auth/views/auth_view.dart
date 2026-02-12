import 'package:bus_ticket/core/constants/app_colors.dart';
import 'package:bus_ticket/core/utils/app_text_style.dart';
import 'package:bus_ticket/features/auth/views/customer_login_view.dart';
import 'package:bus_ticket/features/auth/views/customer_register_view.dart';
import 'package:flutter/material.dart';

import 'admin_login_view.dart';
import 'employee_login_view.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key});

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TransitGo',
          style: AppTextStyle.withColor(AppTextStyle.h3, Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              width: screenWidth,
              padding: EdgeInsets.all(35.0),
              decoration: BoxDecoration(
                color: Colors.pink.withOpacity(.1),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    spreadRadius: 0,
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  RichText(
                    text: TextSpan(
                      text: 'Voyager en toute ',
                      style: AppTextStyle.withColor(
                          AppTextStyle.h2,
                          AppColors.black
                      ),
                      children: [
                        TextSpan(
                          text: 'Simplicite',
                          style: AppTextStyle.withColor(
                              AppTextStyle.h1,
                              AppColors.darkRose
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  Text(
                    'Réservez vos billets de bus en quelques clics, accédez à vos tickets via QR code et voyagez sereinement avec TransitGo.',
                    style: AppTextStyle.withColor(
                        AppTextStyle.bodyLarge,
                        AppColors.greyMedium
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 25,),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CustomerRegisterView()),
                      );
                    },
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.confirmation_number_outlined,
                          size: 30,
                        ),
                        const SizedBox(width: 40),
                        Text(
                          'Réserver un billet',
                          style: AppTextStyle.withColor(
                            AppTextStyle.buttonLarge,
                            AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25,),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const CustomerLoginView()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.white,
                      foregroundColor: AppColors.darkRose,
                    ),
                    child: const Text('Se connecter'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25,),
            Text(
              'Comment ça marche ?',
              style: AppTextStyle.withColor(
                AppTextStyle.h2,
                AppColors.black,
              ),
            ),
            SizedBox(height: 25,),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 80),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icône localisation
                    const SizedBox(height: 12),
                    Icon(
                      Icons.location_on_outlined,
                      size: 42,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 20),
                    // Titre (H2)
                    Text(
                      '1.Choisissez votre trajet',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    // Description
                    Text(
                      'Sélectionnez votre point de départ et d\'arrivée, '
                          'puis choisissez la date et l\'heure qui vous conviennent.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 25,),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 80),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icône localisation
                    const SizedBox(height: 12),
                    Icon(
                      Icons.confirmation_num_outlined,
                      size: 42,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 20),
                    // Titre (H2)
                    Text(
                      '2. Réservez votre siège',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    // Description
                    Text(
                        'Visualisez le plan du bus en temps réel et sélectionnez le siège de votre choix.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 25,),
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 80),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Icône localisation
                    const SizedBox(height: 12),
                    Icon(
                      Icons.qr_code_2_outlined,
                      size: 42,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(height: 20),
                    // Titre (H2)
                    Text(
                      '3. Voyagez tranquille',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    // Description
                    Text(
                      'Recevez votre ticket avec QR code, présentez-le au conducteur et profitez de votre voyage',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 35,),
            Container(
              color: AppColors.greyMedium.withOpacity(.2),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 10,),
                    Text(
                      'Accéder à votre espace',
                      style: AppTextStyle.withColor(
                        AppTextStyle.h2,
                        AppColors.darkRose.withOpacity(.5),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Card(
                      margin: const EdgeInsets.symmetric(horizontal: 40),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            const SizedBox(height: 12),
                            CircleAvatar(
                              radius: 32,
                              backgroundColor: Theme.of(context).colorScheme.primary,
                              child: Icon(
                                Icons.person_outline,
                                size: 42,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Titre (H2)
                            Text(
                              'Espace passager',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 12),
                            // Description
                            Text(
                              'Recherchez des trajets, réservez vos sièges et gérez vos tickets.',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            SizedBox(height: 25,),
                            ElevatedButton(
                              onPressed: () {
                                // action réservation
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const CustomerRegisterView()),
                                );
                              },
                              child: Text(
                                's\'inscrire',
                                style: AppTextStyle.withColor(
                                  AppTextStyle.buttonLarge,
                                  AppColors.white,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(10),
                              child: OutlinedButton(
                                onPressed: () {
                                  // aller vers la page login
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(builder: (_) => const CustomerLoginView()),
                                  );
                                },
                                style: OutlinedButton.styleFrom(
                                  backgroundColor: AppColors.white,
                                  foregroundColor: AppColors.darkRose,
                                ),
                                child: const Text('Se connecter'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Card(
                      margin: const EdgeInsets.symmetric(horizontal: 40),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            const SizedBox(height: 12),
                            CircleAvatar(
                              radius: 32,
                              backgroundColor: AppColors.greyMedium,
                              child: Icon(
                                Icons.drive_eta_outlined,
                                size: 42,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Titre (H2)
                            Text(
                              'Espace Conducteur',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 12),
                            // Description
                            Text(
                              'Consultez vos trajets assignés et validez les tickets des passagers.',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            SizedBox(height: 25,),
                            ElevatedButton(
                              onPressed: () {
                                // action réservation
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const EmployeeLoginView()),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.greyMedium,
                                foregroundColor: AppColors.white,
                              ),
                              child: Text(
                                'acceder',
                                style: AppTextStyle.withColor(
                                  AppTextStyle.buttonLarge,
                                  AppColors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20,),
                    Card(
                      margin: const EdgeInsets.symmetric(horizontal: 40),
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            const SizedBox(height: 12),
                            CircleAvatar(
                              radius: 32,
                              backgroundColor: AppColors.black,
                              child: Icon(
                                Icons.admin_panel_settings_outlined,
                                size: 42,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Titre (H2)
                            Text(
                              'Administration',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                            const SizedBox(height: 12),
                            // Description
                            Text(
                              'Gérez la flotte, les lignes, les utilisateurs et suivez les revenus',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            SizedBox(height: 25,),
                            ElevatedButton(
                              onPressed: () {
                                // action réservation
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => const AdminLoginView()),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.black
                              ),
                              child: Text(
                                'administrer',
                                style: AppTextStyle.withColor(
                                  AppTextStyle.buttonLarge,
                                  AppColors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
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
