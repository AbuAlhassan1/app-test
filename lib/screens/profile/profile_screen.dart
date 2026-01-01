import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';
import '../auth/sign_in_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Get.find<AuthProvider>();
    final localeProvider = Get.find<LocaleProvider>();
    final localizations = AppLocalizations.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.myProfile),
      ),
      child: SafeArea(
        child: Obx(() {
          if (!authProvider.isAuthenticated) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.person_circle,
                    size: 80,
                    color: AppColors.textLight,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  Text(
                    'يجب تسجيل الدخول',
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: AppConstants.largePadding),
                  CupertinoButton.filled(
                    onPressed: () {
                      Get.to(() => const SignInScreen());
                    },
                    child: Text(localizations.signIn),
                  ),
                ],
              ),
            );
          }

          final user = authProvider.currentUser!;

          return ListView(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        CupertinoIcons.person_fill,
                        size: 50,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                    Text(
                      user.fullName,
                      style: AppTextStyles.h2,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.email,
                      style: AppTextStyles.body2,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.largePadding),
              _buildInfoCard(
                localizations.phone,
                user.phone ?? 'غير محدد',
                CupertinoIcons.phone,
              ),
              const SizedBox(height: 12),
              _buildInfoCard(
                localizations.address,
                user.address ?? 'غير محدد',
                CupertinoIcons.location,
              ),
              const SizedBox(height: AppConstants.largePadding),
              _buildSettingsSection(context, localizations, localeProvider, authProvider),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.systemGrey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
          ),
          const SizedBox(width: AppConstants.defaultPadding),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.caption,
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: AppTextStyles.body1,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection(
    BuildContext context,
    AppLocalizations localizations,
    LocaleProvider localeProvider,
    AuthProvider authProvider,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.systemGrey.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSettingsTile(
            localizations.language,
            localeProvider.isArabic ? 'العربية' : 'English',
            CupertinoIcons.globe,
            () {
              localeProvider.toggleLocale();
            },
          ),
          Container(
            height: 1,
            color: AppColors.divider,
            margin: const EdgeInsets.only(left: 56),
          ),
          _buildSettingsTile(
            localizations.signOut,
            '',
            CupertinoIcons.square_arrow_left,
            () {
              showCupertinoDialog(
                context: context,
                builder: (context) => CupertinoAlertDialog(
                  title: Text(localizations.signOut),
                  content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
                  actions: [
                    CupertinoDialogAction(
                      child: Text(localizations.cancel),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    CupertinoDialogAction(
                      isDestructiveAction: true,
                      onPressed: () {
                        authProvider.signOut();
                        Navigator.of(context).pop();
                      },
                      child: Text(localizations.signOut),
                    ),
                  ],
                ),
              );
            },
            isDestructive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(
    String title,
    String trailing,
    IconData icon,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.defaultPadding,
          vertical: 12,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isDestructive ? AppColors.error : AppColors.primary,
            ),
            const SizedBox(width: AppConstants.defaultPadding),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.body1.copyWith(
                  color: isDestructive ? AppColors.error : AppColors.textPrimary,
                ),
              ),
            ),
            if (trailing.isNotEmpty) ...[
              Text(
                trailing,
                style: AppTextStyles.body2,
              ),
              const SizedBox(width: 8),
            ],
            Icon(
              CupertinoIcons.forward,
              size: 18,
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
