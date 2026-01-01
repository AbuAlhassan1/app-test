import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    final authProvider = Get.find<AuthProvider>();
    final localizations = AppLocalizations.of(context);
    
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(localizations.signIn),
          content: const Text('الرجاء إدخال البريد الإلكتروني وكلمة المرور'),
          actions: [
            CupertinoDialogAction(
              child: Text(localizations.done),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      );
      return;
    }

    final success = await authProvider.signIn(
      _emailController.text,
      _passwordController.text,
    );

    if (success && mounted) {
      Get.back();
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Get.find<AuthProvider>();
    final localizations = AppLocalizations.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.signIn),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppConstants.largePadding),
              Icon(
                CupertinoIcons.person_circle,
                size: 80,
                color: AppColors.primary,
              ),
              const SizedBox(height: AppConstants.largePadding),
              Text(
                localizations.signIn,
                style: AppTextStyles.h2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.largePadding),
              CustomTextField(
                controller: _emailController,
                placeholder: localizations.email,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: const Icon(
                  CupertinoIcons.mail,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppConstants.defaultPadding),
              CustomTextField(
                controller: _passwordController,
                placeholder: localizations.password,
                obscureText: true,
                prefixIcon: const Icon(
                  CupertinoIcons.lock,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppConstants.largePadding),
              Obx(() => CustomButton(
                    text: localizations.signIn,
                    onPressed: _handleSignIn,
                    isLoading: authProvider.isLoading,
                  )),
              const SizedBox(height: AppConstants.defaultPadding),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'ليس لديك حساب؟ ',
                    style: AppTextStyles.body2,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.off(() => const SignUpScreen());
                    },
                    child: Text(
                      localizations.signUp,
                      style: AppTextStyles.body1.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
