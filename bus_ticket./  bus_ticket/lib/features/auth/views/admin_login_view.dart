import 'package:bus_ticket/features/auth/views/widget/auth_field.dart';
import 'package:bus_ticket/features/auth/views/widget/auth_gradia_button.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/utils/app_text_style.dart';

class AdminLoginView extends StatefulWidget {
  const AdminLoginView({super.key});

  @override
  State<AdminLoginView> createState() => _AdminLoginViewState();
}

class _AdminLoginViewState extends State<AdminLoginView> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    nameController.dispose();
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUp() {
    if (formKey.currentState!.validate()) {
      debugPrint("Formulaire valide");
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
                            AppColors.darkRose,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Center(
                        child: Text(
                          'Inscrivez-vous pour réserver vos billets de bus',
                          textAlign: TextAlign.center,
                          style: AppTextStyle.withColor(
                            AppTextStyle.bodyLarge,
                            AppColors.greyMedium,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      AuthField(
                        labelText: 'Email',
                        icon: Icons.admin_panel_settings_outlined,
                        controller: emailController,
                      ),
                      const SizedBox(height: 15),

                      AuthField(
                        labelText: 'Mot de passe',
                        icon: Icons.lock,
                        controller: passwordController,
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
                              text: 'Déjà un compte ?',
                              style: AppTextStyle.withColor(
                                AppTextStyle.bodyMedium,
                                Colors.grey[600]!,
                              ),
                              children: [
                                TextSpan(
                                  text: ' Se connecter',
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
        )
    );
  }
}
