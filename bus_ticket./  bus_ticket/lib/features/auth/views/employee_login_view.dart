import 'package:bus_ticket/features/auth/views/widget/auth_field.dart';
import 'package:bus_ticket/features/auth/views/widget/auth_gradia_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/network/api_client.dart';
import '../../../core/utils/app_text_style.dart';
import '../../driver/views/employe_home_page.dart';

class EmployeeLoginView extends StatefulWidget {
  const EmployeeLoginView({super.key});

  @override
  State<EmployeeLoginView> createState() => _EmployeeLoginViewState();
}

class _EmployeeLoginViewState extends State<EmployeeLoginView> {
  final formKey = GlobalKey<FormState>();

  final employeeCodeController = TextEditingController();
  final busCodeController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    employeeCodeController.dispose();
    busCodeController.dispose();
    super.dispose();
  }

  void _onSignUp() async {// 1. Vérifier la validation du formulaire
    if (!formKey.currentState!.validate()) return;

    // 2. Éviter les clics multiples si déjà en cours de chargement
    if (_loading) return;

    setState(() => _loading = true);

    try {
      final api = ApiService();

      // 3. Exécuter l'appel API
      final res = await api.employeeLogin(
        employeeId: int.parse(employeeCodeController.text.trim()),
        busId: int.parse(busCodeController.text.trim()),
      );

      // 4. Vérifier si le widget est toujours monté avant de naviguer (Best Practice)
      if (!mounted) return;

      // 5. Navigation en cas de succès
      // Note: On utilise souvent pushReplacementNamed pour éviter que l'employé ne revienne au login avec le bouton retour
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => EmployeeClientsPage()),
      );

    } catch (e) {
      // 6. Gestion d'erreur propre
      if (!mounted) return;
      print('$e');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erreur de connexion : $e'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      // 7. Arrêter le chargement quoi qu'il arrive
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.pink.withOpacity(.25),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: AppColors.white,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      /// LOGO / TITLE
                      Center(
                        child: Text(
                          'TransitGo',
                          style: AppTextStyle.withColor(
                            AppTextStyle.h1,
                            AppColors.black,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Center(
                        child: Text(
                          'Connectez-vous avec votre code employé',
                          textAlign: TextAlign.center,
                          style: AppTextStyle.withColor(
                            AppTextStyle.bodyLarge,
                            AppColors.greyMedium,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      /// FORM FIELDS
                      AuthField(
                        labelText: 'Code employe',
                        icon: Icons.work,
                        controller: employeeCodeController,
                      ),
                      const SizedBox(height: 15),
                      AuthField(
                        labelText: 'Code bus',
                        icon: Icons.lock,
                        controller: busCodeController,
                        isPassword: true,
                      ),

                      const SizedBox(height: 25),

                      /// BUTTON
                      AuthGradianButton(
                        onPressed: _onSignUp,
                        buttonText: 'S\'inscrire',
                      ),

                      const SizedBox(height: 25),

                      /// FOOTER
                      Center(
                        child: GestureDetector(
                          onTap: () => Get.back(),
                          child: RichText(
                            text: TextSpan(
                              text: 'Probleme de connexion ?',
                              style: AppTextStyle.withColor(
                                AppTextStyle.bodyMedium,
                                Colors.grey[600]!,
                              ),
                              children: [
                                TextSpan(
                                  text: 'Contacter l\'administrateur',
                                  style: AppTextStyle.withColor(
                                    AppTextStyle.bodyMedium,
                                    Theme.of(context).primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
    );
  }
}
