import 'package:flutter/material.dart';
import '../errors/app_exceptions.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_theme.dart';
import '../constants/app_constants.dart';

/// Enhanced error display widget with retry functionality
/// Single Responsibility: Displays error state with retry option
/// Layout Safety: Uses explicit constraints to prevent hit test errors
class AppErrorWidget extends StatelessWidget {
  final AppException error;
  final VoidCallback onRetry;

  const AppErrorWidget({
    super.key,
    required this.error,
    required this.onRetry,
  });

  String _getErrorMessage(AppException error) {
    if (error is NetworkException) {
      return AppConstants.networkError;
    } else if (error is ServerException) {
      return AppConstants.serverError;
    } else if (error is ParseException) {
      return AppConstants.parseError;
    } else {
      return error.message;
    }
  }

  IconData _getErrorIcon(AppException error) {
    if (error is NetworkException) {
      return Icons.wifi_off;
    } else if (error is ServerException) {
      return Icons.cloud_off;
    } else if (error is ParseException) {
      return Icons.broken_image;
    } else {
      return Icons.error_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Layout Safety: Center and Padding ensure proper constraints
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppTheme.spacingL),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.error.withValues(alpha: 0.1),
              ),
              child: Icon(
                _getErrorIcon(error),
                size: 64,
                color: AppColors.error,
              ),
            ),
            const SizedBox(height: AppTheme.spacingL),
            Text(
              'Oops! Something went wrong',
              style: AppTextStyles.headlineSmall(context),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.spacingM),
            Text(
              _getErrorMessage(error),
              style: AppTextStyles.bodyMedium(context).copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppTheme.spacingXL),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text(AppConstants.retryButton),
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppTheme.spacingXL,
                  vertical: AppTheme.spacingM,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
