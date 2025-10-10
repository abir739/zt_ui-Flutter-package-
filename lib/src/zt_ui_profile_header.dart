import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class ZTUIProfileHeader extends StatelessWidget {
  final String name;
  final String email;
  final String? profileImageUrl;
  final String? coverImageUrl;
  final bool isEditMode;
  final VoidCallback? onProfileImageTap;
  final VoidCallback? onCoverImageTap;
  final VoidCallback? onSettingsTap;
  final Widget? badge;
  final double expandedHeight;
  final double profileImageRadius;

  const ZTUIProfileHeader({
    super.key,
    required this.name,
    required this.email,
    this.profileImageUrl,
    this.coverImageUrl,
    this.isEditMode = false,
    this.onProfileImageTap,
    this.onCoverImageTap,
    this.onSettingsTap,
    this.badge,
    this.expandedHeight = 280,
    this.profileImageRadius = 60,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SliverAppBar(
      expandedHeight: expandedHeight,
      pinned: true,
      stretch: true,
      flexibleSpace: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            fit: StackFit.expand,
            children: [
              // Cover Image
              _buildCoverImage(colorScheme),

              // Overlay gradient
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.2),
                    ],
                  ),
                ),
              ),

              // Profile Picture
              Positioned(
                bottom: 20,
                left: 24,
                child: _buildProfileImage(colorScheme),
              ),

              // Cover photo edit button
              if (isEditMode && onCoverImageTap != null)
                Positioned(
                  bottom: 16,
                  right: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.5),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.camera_alt, color: Colors.white),
                      onPressed: onCoverImageTap,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
      actions: [
        if (onSettingsTap != null)
          Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.settings_outlined, color: Colors.white),
              onPressed: onSettingsTap,
            ),
          ),
      ],
    );
  }

  Widget _buildCoverImage(ColorScheme colorScheme) {
    if (coverImageUrl != null) {
      return CachedNetworkImage(
        imageUrl: coverImageUrl!,
        fit: BoxFit.cover,
        placeholder: (context, url) => _buildCoverPlaceholder(colorScheme),
        errorWidget: (context, url, error) => _buildCoverPlaceholder(colorScheme),
      );
    }
    return _buildCoverPlaceholder(colorScheme);
  }

  Widget _buildCoverPlaceholder(ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [colorScheme.primary, colorScheme.secondary],
        ),
      ),
      child: const Icon(
        Icons.image,
        size: 80,
        color: Colors.white54,
      ),
    );
  }

  Widget _buildProfileImage(ColorScheme colorScheme) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: colorScheme.surface,
          width: 5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          CircleAvatar(
            radius: profileImageRadius,
            backgroundColor: colorScheme.primaryContainer,
            child: profileImageUrl != null
                ? CachedNetworkImage(
                    imageUrl: profileImageUrl!,
                    imageBuilder: (context, imageProvider) => Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: imageProvider,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    placeholder: (context, url) => Icon(
                      Icons.person,
                      size: 50,
                      color: colorScheme.onPrimaryContainer,
                    ),
                    errorWidget: (context, url, error) => Icon(
                      Icons.person,
                      size: 50,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  )
                : Icon(
                    Icons.person,
                    size: 50,
                    color: colorScheme.onPrimaryContainer,
                  ),
          ),
          if (isEditMode && onProfileImageTap != null)
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colorScheme.surface,
                    width: 3,
                  ),
                ),
                child: IconButton(
                  icon: const Icon(Icons.camera_alt, size: 20),
                  color: colorScheme.onPrimary,
                  onPressed: onProfileImageTap,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Companion widget for the info section below the header
class ZTUIProfileInfo extends StatelessWidget {
  final String name;
  final String email;
  final Widget? badge;
  final Widget? stats;

  const ZTUIProfileInfo({
    super.key,
    required this.name,
    required this.email,
    this.badge,
    this.stats,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      children: [
        const SizedBox(height: 10),
        
        // Badge
        if (badge != null) ...[
          badge!,
          const SizedBox(height: 12),
        ],

        // Name
        Text(
          name,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        
        // Email
        Text(
          email,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurface.withOpacity(0.7),
          ),
        ),
        
        // Stats
        if (stats != null) ...[
          const SizedBox(height: 20),
          stats!,
        ],
      ],
    );
  }
}