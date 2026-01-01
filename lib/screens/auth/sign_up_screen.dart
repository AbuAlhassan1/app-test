import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import 'sign_in_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    final authProvider = Get.find<AuthProvider>();
    final localizations = AppLocalizations.of(context);
    
    if (_fullNameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(localizations.signUp),
          content: const Text('الرجاء ملء جميع الحقول المطلوبة'),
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

    if (_passwordController.text != _confirmPasswordController.text) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(localizations.signUp),
          content: const Text('كلمات المرور غير متطابقة'),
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

    final success = await authProvider.signUp(
      email: _emailController.text,
      password: _passwordController.text,
      fullName: _fullNameController.text,
      phone: _phoneController.text.isEmpty ? null : _phoneController.text,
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
        middle: Text(localizations.signUp),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: AppConstants.defaultPadding),
              Icon(
                CupertinoIcons.person_add,
                size: 80,
                color: AppColors.primary,
              ),
              const SizedBox(height: AppConstants.largePadding),
              Text(
                localizations.signUp,
                style: AppTextStyles.h2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.largePadding),
              CustomTextField(
                controller: _fullNameController,
                placeholder: localizations.fullName,
                prefixIcon: const Icon(
                  CupertinoIcons.person,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppConstants.defaultPadding),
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
                controller: _phoneController,
                placeholder: localizations.phone,
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(
                  CupertinoIcons.phone,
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
              const SizedBox(height: AppConstants.defaultPadding),
              CustomTextField(
                controller: _confirmPasswordController,
                placeholder: localizations.confirmPassword,
                obscureText: true,
                prefixIcon: const Icon(
                  CupertinoIcons.lock,
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppConstants.largePadding),
              Obx(() => CustomButton(
                    text: localizations.signUp,
                    onPressed: _handleSignUp,
                    isLoading: authProvider.isLoading,
                  )),
              const SizedBox(height: AppConstants.defaultPadding),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'لديك حساب بالفعل؟ ',
                    style: AppTextStyles.body2,
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.off(() => const SignInScreen());
                    },
                    child: Text(
                      localizations.signIn,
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
