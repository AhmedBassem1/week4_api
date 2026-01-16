import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_text_styles.dart';
import '../core/theme/app_theme.dart';
import '../core/widgets/app_error_widget.dart';
import '../data/models/user.dart';
import '../viewmodels/user_view_model.dart';
import 'user_profile_view.dart';

/// User List Screen with enhanced UI/UX
/// Single Responsibility: Displays user list UI
/// Layout Safety: Ensures all widgets have explicit constraints before hit testing
class UserListView extends StatefulWidget {
  const UserListView({super.key});

  @override
  State<UserListView> createState() => _UserListViewState();
}

class _UserListViewState extends State<UserListView> {
  @override
  void initState() {
    super.initState();
    // Fetch users when screen is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<UserViewModel>().fetchUsers();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Gradient App Bar
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                AppConstants.usersListTitle,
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
              ),
            ),
            backgroundColor: AppColors.primary,
          ),
          // Content
          Consumer<UserViewModel>(
            builder: (context, viewModel, child) {
              // Loading state with skeleton
              if (viewModel.isLoading) {
                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return _buildSkeletonItem(index);
                    },
                    childCount: 5,
                    addAutomaticKeepAlives: false,
                    addRepaintBoundaries: true,
                  ),
                );
              }

              // Error state
              if (viewModel.hasError && viewModel.error != null) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: AppErrorWidget(
                    error: viewModel.error!,
                    onRetry: () => viewModel.retry(),
                  ),
                );
              }

              // Empty state
              if (viewModel.isEmpty) {
                return SliverFillRemaining(
                  hasScrollBody: false,
                  child: _buildEmptyState(context),
                );
              }

              // Data state - Display list of users
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return _buildUserItem(
                      context,
                      viewModel.users[index],
                      index,
                      () => _navigateToProfile(context, viewModel.users[index], viewModel),
                    );
                  },
                  childCount: viewModel.users.length,
                  addAutomaticKeepAlives: false,
                  addRepaintBoundaries: true,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  /// Builds a user list item with safe animation and layout constraints
  /// Layout Safety: Ensures InkWell has explicit constraints and layout completion before hit testing
  Widget _buildUserItem(
    BuildContext context,
    User user,
    int index,
    VoidCallback onTap,
  ) {
    // Use a stateful widget wrapper to ensure layout completion before enabling gestures
    return _SafeAnimatedListItem(
      index: index,
      child: Card(
        margin: const EdgeInsets.symmetric(
          horizontal: AppTheme.spacingM,
          vertical: AppTheme.spacingS,
        ),
        child: Material(
          // Material wrapper ensures proper hit testing and ripple effects
          color: Colors.transparent,
          child: InkWell(
            // Layout Safety: InkWell is safe here because it's inside Material with explicit constraints
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppTheme.radiusM),
            child: Padding(
              padding: const EdgeInsets.all(AppTheme.spacingM),
              child: Row(
                children: [
                  // Avatar with gradient border - explicit size constraints
                  SizedBox(
                    width: 62, // Explicit width: 28*2 + 3*2
                    height: 62, // Explicit height: 28*2 + 3*2
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppColors.avatarGradient,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withValues(alpha: 0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(3),
                      child: CircleAvatar(
                        radius: 28,
                        backgroundImage: user.image != null
                            ? NetworkImage(user.image!)
                            : null,
                        onBackgroundImageError: (exception, stackTrace) {
                          // Handle image loading errors silently
                        },
                        child: user.image == null
                            ? Icon(
                                Icons.person,
                                size: 28,
                                color: AppColors.textSecondary,
                              )
                            : null,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingM),
                  // User info - Expanded ensures proper constraints within Row
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min, // Prevents overflow
                      children: [
                        Text(
                          user.name,
                          style: AppTextStyles.titleMedium(context),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: AppTheme.spacingXS),
                        Text(
                          user.email,
                          style: AppTextStyles.bodySmall(context).copyWith(
                            color: AppColors.textSecondary,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingS), // Spacing before icon
                  Icon(
                    Icons.chevron_right,
                    color: AppColors.textTertiary,
                    size: 24, // Explicit size
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Builds a skeleton item for loading state
  /// Layout Safety: Ensures explicit constraints for safe layout
  Widget _buildSkeletonItem(int index) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: AppTheme.spacingM,
        vertical: AppTheme.spacingS,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingM),
        child: Row(
          children: [
            // Skeleton avatar - explicit size
            const SizedBox(
              width: 56,
              height: 56,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surfaceVariant,
                ),
              ),
            ),
            const SizedBox(width: AppTheme.spacingM),
            // Skeleton text - Expanded ensures constraints
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 16,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppTheme.radiusS),
                      color: AppColors.surfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppTheme.spacingS),
                  Container(
                    height: 12,
                    width: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppTheme.radiusS),
                      color: AppColors.surfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingXL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.people_outline,
              size: 64,
              color: AppColors.textTertiary,
            ),
            const SizedBox(height: AppTheme.spacingL),
            Text(
              AppConstants.emptyUsersMessage,
              style: AppTextStyles.bodyLarge(context).copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// Navigates to profile screen safely
  /// Layout Safety: Ensures navigation happens synchronously but safely
  void _navigateToProfile(BuildContext context, User user, UserViewModel viewModel) {
    // Ensure we have a valid context before navigation
    if (!context.mounted) return;

    // Select user first
    viewModel.selectUser(user);

    // Navigate synchronously - Flutter handles layout completion automatically
    // The key is ensuring the source widget (InkWell) is fully laid out before tap
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const UserProfileView(),
      ),
    );
  }
}

/// Safe animated list item wrapper
/// Layout Safety: Ensures layout completion before enabling animations and hit testing
class _SafeAnimatedListItem extends StatefulWidget {
  final Widget child;
  final int index;

  const _SafeAnimatedListItem({
    required this.child,
    required this.index,
  });

  @override
  State<_SafeAnimatedListItem> createState() => _SafeAnimatedListItemState();
}

class _SafeAnimatedListItemState extends State<_SafeAnimatedListItem> {
  bool _isLaidOut = false;

  @override
  void initState() {
    super.initState();
    // Mark as laid out after the first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _isLaidOut = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Use LayoutBuilder to check constraints
    return LayoutBuilder(
      builder: (context, constraints) {
        // Ensure we have valid constraints before proceeding
        final hasValidConstraints = constraints.maxHeight > 0 && constraints.maxWidth > 0;

        // If not laid out or invalid constraints, return child without animation
        if (!_isLaidOut || !hasValidConstraints) {
          return widget.child;
        }

        // Apply animation only after layout is confirmed complete
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: Duration(milliseconds: 300 + (widget.index * 50)),
          curve: Curves.easeOut,
          builder: (context, value, child) {
            return AnimatedOpacity(
              opacity: value,
              duration: const Duration(milliseconds: 200),
              child: Transform.translate(
                offset: Offset(0, 20 * (1 - value)),
                child: child,
              ),
            );
          },
          child: widget.child,
        );
      },
    );
  }
}
