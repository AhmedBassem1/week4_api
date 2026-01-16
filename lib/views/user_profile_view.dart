import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/app_loader.dart';
import '../viewmodels/user_view_model.dart';

/// User Profile Screen with enhanced UI/UX and hero animation
/// Single Responsibility: Displays user profile UI
/// Layout Safety: Ensures Hero widgets have stable source & destination sizes
class UserProfileView extends StatelessWidget {
  const UserProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<UserViewModel>(
        builder: (context, viewModel, child) {
          // Loading state
          if (viewModel.selectedUser == null) {
            return const AppLoader();
          }

          final user = viewModel.selectedUser!;

          return CustomScrollView(
            slivers: [
              // Gradient App Bar with hero image
              SliverAppBar(
                expandedHeight: 200,
                floating: false,
                pinned: true,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    AppConstants.userProfileTitle,
                    style: AppTextStyles.titleLarge(context).copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  centerTitle: true,
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: AppColors.primaryGradient,
                    ),
                    child: Center(
                      // Layout Safety: Ensure Hero widget has explicit size constraints
                      child: SizedBox(
                        width: 108, // Explicit width: 50*2 + 4*2
                        height: 108, // Explicit height: 50*2 + 4*2
                        child: Hero(
                          tag: 'user_avatar_${user.id}',
                          // Layout Safety: Wrap Hero child in Material to ensure proper hit testing
                          child: Material(
                            color: Colors.transparent,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 4,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.2),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: CircleAvatar(
                                radius: 50,
                                backgroundImage: user.image != null
                                    ? NetworkImage(user.image!)
                                    : null,
                                onBackgroundImageError: (exception, stackTrace) {
                                  // Handle image loading errors silently
                                },
                                child: user.image == null
                                    ? Icon(
                                        Icons.person,
                                        size: 50,
                                        color: AppColors.textSecondary,
                                      )
                                    : null,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                backgroundColor: AppColors.primary,
              ),
              // Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(AppTheme.spacingM),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: AppTheme.spacingXL),
                      // User name card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppTheme.spacingL),
                          child: Column(
                            children: [
                              // Layout Safety: Hero text needs explicit constraints
                              Hero(
                                tag: 'user_name_${user.id}',
                                child: Material(
                                  color: Colors.transparent,
                                  child: Text(
                                    user.name,
                                    style: AppTextStyles.headlineMedium(context),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                              const SizedBox(height: AppTheme.spacingS),
                              Text(
                                '@${user.username}',
                                style: AppTextStyles.bodyMedium(context).copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: AppTheme.spacingM),
                      // User details card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(AppTheme.spacingL),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Contact Information',
                                style: AppTextStyles.titleLarge(context),
                              ),
                              const SizedBox(height: AppTheme.spacingL),
                              _buildInfoRow(
                                context,
                                icon: Icons.email_outlined,
                                label: 'Email',
                                value: user.email,
                                color: AppColors.primary,
                              ),
                              const Divider(height: AppTheme.spacingXL),
                              _buildInfoRow(
                                context,
                                icon: Icons.person_outline,
                                label: 'Username',
                                value: user.username,
                                color: AppColors.secondary,
                              ),
                              const Divider(height: AppTheme.spacingXL),
                              _buildInfoRow(
                                context,
                                icon: Icons.tag_outlined,
                                label: 'User ID',
                                value: user.id.toString(),
                                color: AppColors.accent,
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
          );
        },
      ),
    );
  }

  /// Helper method to build an information row
  Widget _buildInfoRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(AppTheme.spacingS),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(AppTheme.radiusS),
          ),
          child: Icon(
            icon,
            color: color,
            size: 24,
          ),
        ),
        const SizedBox(width: AppTheme.spacingM),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.labelMedium(context).copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppTheme.spacingXS),
              Text(
                value,
                style: AppTextStyles.bodyLarge(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
