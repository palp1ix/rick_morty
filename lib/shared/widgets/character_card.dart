import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/core/router/router.gr.dart';
import 'package:rick_morty/domain/entities/character.dart';
import 'package:rick_morty/shared/bloc/favorite_cubit/favorite_cubit.dart';

/// A card widget to display summary information about a single character.
class CharacterCard extends StatefulWidget {
  final Character character;

  const CharacterCard({super.key, required this.character});

  @override
  State<CharacterCard> createState() => _CharacterCardState();
}

class _CharacterCardState extends State<CharacterCard> {
  /// Helper to get a dynamic icon for gender
  IconData _getGenderIcon(String gender) {
    switch (gender) {
      case 'Male':
        return Icons.male;
      case 'Female':
        return Icons.female;
      case 'Genderless':
        return Icons.transgender;
      default:
        return Icons.help_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use theme's card theme for consistent styling
    final cardTheme = Theme.of(context).cardTheme;

    return GestureDetector(
      onTap: () {
        // Push to details screen
        context.router.push(CharacterDetailRoute(character: widget.character));
      },
      child: Card(
        margin: cardTheme.margin,
        shape: cardTheme.shape,
        clipBehavior: Clip.antiAlias,
        elevation: cardTheme.elevation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image part
            AspectRatio(
              aspectRatio: 1.2, // Gives the image a consistent widescreen feel
              child: _buildImageWithStatus(context),
            ),
            // Info part
            Expanded(child: _buildCharacterInfo(context)),
          ],
        ),
      ),
    );
  }

  /// Builds the top part of the card: Image + Status Badge
  Widget _buildImageWithStatus(BuildContext context) {
    final theme = Theme.of(context);
    final bool isCurrentlyFavorite = context.select(
      (FavoriteCubit cubit) =>
          cubit.state.favorites.any((fav) => fav.id == widget.character.id),
    );
    return Stack(
      children: [
        // The Character Image
        Positioned.fill(
          child: Image.network(
            widget.character.image,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator.adaptive(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.grey[300],
                child: Icon(
                  Icons.broken_image,
                  size: 50,
                  color: Colors.grey[600],
                ),
              );
            },
          ),
        ),

        // The Status Badge (Pinned to Top-Left)
        Positioned(
          top: 12.0,
          left: 12.0,
          child: _StatusBadge(status: widget.character.status),
        ),

        // Favourite button (Pinned to Top-Right)
        Positioned(
          top: 4,
          right: 8.0,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: theme.colorScheme.surface.withValues(alpha: 0.4),
            ),
            child: IconButton(
              onPressed: () {
                context.read<FavoriteCubit>().toggleFavorite(widget.character);
              },
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
              icon: Icon(
                Icons.favorite,
                color: isCurrentlyFavorite
                    ? Colors.red
                    : theme.colorScheme.onSurface.withValues(alpha: 0.6),
                size: 22,
              ), // Default 'not favorited' icon
              color: theme.colorScheme.onSurface, // White icon for visibility
              tooltip: 'Add to favorites',
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the bottom part of the card: Text Info
  Widget _buildCharacterInfo(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // Distributes space between name/species and detailed info
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Top info: Name and Species
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.character.name,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4.0),
              Text(
                widget.character.species,
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ],
          ),
          // Bottom info: Location, Origin, Gender
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _CharacterInfoRow(
                icon: Icons.place_outlined,
                label: 'Last Seen:',
                value: widget.character.location.name,
              ),
              const SizedBox(height: 4.0),
              _CharacterInfoRow(
                icon: Icons.trip_origin_outlined,
                label: 'Origin:',
                value: widget.character.origin.name,
              ),
              const SizedBox(height: 4.0),
              _CharacterInfoRow(
                icon: _getGenderIcon(widget.character.gender),
                label: 'Gender:',
                value: widget.character.gender,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// A private widget to display the character's status with a colored badge.
class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final String status;

  Color _getStatusColor(String status, ColorScheme colorScheme) {
    switch (status) {
      case 'Alive':
        return Colors.green.shade400;
      case 'Dead':
        return colorScheme.error; // Use theme's error color
      default:
        return Colors.grey.shade600;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        color: _getStatusColor(status, theme.colorScheme),
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Text(
        status,
        style: theme.textTheme.bodySmall?.copyWith(
          color: Colors.white, // Status text is always white for contrast
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// A private widget to display a single line of character info with an icon.
class _CharacterInfoRow extends StatelessWidget {
  const _CharacterInfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: colorScheme.onSurface.withValues(alpha: 0.6),
        ),
        const SizedBox(width: 8.0),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 4.0),
        Expanded(
          child: Text(
            value,
            style: textTheme.bodySmall,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
