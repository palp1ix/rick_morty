import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:rick_morty/domain/entities/character.dart';

/// Displays detailed information about a single character.
/// It's built with a CustomScrollView to provide a collapsing app bar effect.
@RoutePage()
class CharacterDetailScreen extends StatelessWidget {
  final Character character;

  const CharacterDetailScreen({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _CharacterDetailAppBar(character: character),
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 24),
              _CreationDate(created: character.created),
              const SizedBox(height: 16),

              _InfoCard(character: character),
              const SizedBox(height: 16),
              _LocationInfo(
                origin: character.origin,
                location: character.location,
              ),
              const SizedBox(height: 24),
            ]),
          ),
        ],
      ),
    );
  }
}

// --- Screen Widgets ---

/// A SliverAppBar that shows the character's image and name.
/// The image fades as the app bar collapses.
class _CharacterDetailAppBar extends StatelessWidget {
  final Character character;

  const _CharacterDetailAppBar({required this.character});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SliverAppBar(
      expandedHeight: 300.0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        title: Text(
          character.name,
          style: theme.textTheme.displayLarge?.copyWith(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(character.image, fit: BoxFit.cover),
            // Gradient overlay for better title readability.
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: <Color>[
                    Color.fromARGB(200, 0, 0, 0),
                    Color(0x00000000),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A card displaying the character's status, species, and gender.
class _InfoCard extends StatelessWidget {
  final Character character;

  const _InfoCard({required this.character});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _InfoColumn(title: 'Status', value: character.status),
            _InfoColumn(title: 'Species', value: character.species),
            _InfoColumn(title: 'Gender', value: character.gender),
          ],
        ),
      ),
    );
  }
}

/// A reusable widget to display a piece of information with a title.
class _InfoColumn extends StatelessWidget {
  final String title;
  final String value;

  const _InfoColumn({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          title,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w300,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.primaryColor,
          ),
        ),
      ],
    );
  }
}

/// Displays the character's origin and last known location.
class _LocationInfo extends StatelessWidget {
  final CharacterLocation origin;
  final CharacterLocation location;

  const _LocationInfo({required this.origin, required this.location});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Locations', style: theme.textTheme.displayLarge),
          const SizedBox(height: 16),
          _LocationDetailRow(
            icon: Icons.flight_takeoff_rounded,
            label: 'Origin',
            location: origin.name,
          ),
          const SizedBox(height: 12),
          _LocationDetailRow(
            icon: Icons.location_on_rounded,
            label: 'Last Known Location',
            location: location.name,
          ),
        ],
      ),
    );
  }
}

/// A reusable row for displaying a location detail with an icon.
class _LocationDetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String location;

  const _LocationDetailRow({
    required this.icon,
    required this.label,
    required this.location,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Icon(icon, color: theme.colorScheme.primary),
        const SizedBox(width: 15),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                location,
                style: theme.textTheme.bodyLarge,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Displays when the character entry was created.
class _CreationDate extends StatelessWidget {
  final DateTime created;

  const _CreationDate({required this.created});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final formattedDate = DateFormat.yMMMMd().format(created);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Created: $formattedDate',
            style: theme.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}
