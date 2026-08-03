import 'package:flutter/material.dart';

/// A Material Design 3 user profile card component.
///
/// Displays user avatar, name, email, action buttons, and user statistics.
/// Fully themed using [ThemeData] colorScheme without hardcoded colors.
class UserProfileCard extends StatelessWidget {
  /// User's full display name
  final String name;

  /// User's email address
  final String email;

  /// Optional image URL for user's profile avatar
  final String? avatarUrl;

  /// Number of published posts
  final int postsCount;

  /// Number of followers
  final int followersCount;

  /// Number of users being followed
  final int followingCount;

  /// Optional callback when "Follow" button is pressed
  final VoidCallback? onFollowPressed;

  /// Optional callback when "Message" button is pressed
  final VoidCallback? onMessagePressed;

  const UserProfileCard({
    super.key,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.postsCount,
    required this.followersCount,
    required this.followingCount,
    this.onFollowPressed,
    this.onMessagePressed,
  });

  /// Helper method to extract up to 2 uppercase initials from user name
  String _getInitials(String fullName) {
    if (fullName.trim().isEmpty) return '?';
    final parts = fullName.trim().split(RegExp(r'\s+'));
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }

  /// Helper method to format large stat counts (e.g., 12800 -> 12.8k)
  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1).replaceAll('.0', '')}M';
    } else if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1).replaceAll('.0', '')}k';
    }
    return count.toString();
  }

  @override
  Widget build(BuildContext context) {
    // Read theme and color scheme for dynamic Material 3 styling (Requirement 7)
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      // Requirement 6: Material 3 Card with proper elevation
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        // Requirement 8: Proper padding (16px)
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // =========================================================
            // SECTION 1: CIRCULAR USER AVATAR WITH INITIALS FALLBACK
            // Requirement 1: CircleAvatar (radius 32) with fallback initials
            // =========================================================
            CircleAvatar(
              radius: 32,
              backgroundColor: colorScheme.primaryContainer,
              foregroundColor: colorScheme.onPrimaryContainer,
              backgroundImage: (avatarUrl != null && avatarUrl!.trim().isNotEmpty)
                  ? NetworkImage(avatarUrl!)
                  : null,
              child: (avatarUrl == null || avatarUrl!.trim().isEmpty)
                  ? Text(
                      _getInitials(name),
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  : null,
            ),

            // Requirement 8: 8px spacing between elements
            const SizedBox(height: 8),

            // =========================================================
            // SECTION 2: USER DETAILS (NAME & EMAIL)
            // =========================================================
            // Requirement 2: Username using titleLarge TextStyle
            Text(
              name,
              style: theme.textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 4),

            // Requirement 3: Email using bodyMedium in onSurfaceVariant color
            Text(
              email,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            const SizedBox(height: 16),

            // =========================================================
            // SECTION 3: SIDE-BY-SIDE ACTION BUTTONS
            // Requirement 4: FilledButton ("Follow") and OutlinedButton ("Message")
            // =========================================================
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onFollowPressed ?? () {},
                    icon: const Icon(Icons.person_add, size: 18),
                    label: const Text('Follow'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onMessagePressed ?? () {},
                    icon: const Icon(Icons.chat_bubble_outline, size: 18),
                    label: const Text('Message'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // =========================================================
            // SECTION 4: USER STATISTICS ROW
            // Requirement 5: Row of 3 stats (Posts, Followers, Following) using Column
            // =========================================================
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatColumn(
                  context: context,
                  count: _formatCount(postsCount),
                  label: 'Posts',
                ),
                Container(
                  height: 24,
                  width: 1,
                  color: colorScheme.outlineVariant.withOpacity(0.5),
                ),
                _buildStatColumn(
                  context: context,
                  count: _formatCount(followersCount),
                  label: 'Followers',
                ),
                Container(
                  height: 24,
                  width: 1,
                  color: colorScheme.outlineVariant.withOpacity(0.5),
                ),
                _buildStatColumn(
                  context: context,
                  count: _formatCount(followingCount),
                  label: 'Following',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Helper widget to build a single stat item (Column: number + label)
  Widget _buildStatColumn({
    required BuildContext context,
    required String count,
    required String label,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Stat number using titleMedium
        Text(
          count,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 2),
        // Stat label using bodySmall in onSurfaceVariant color
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}