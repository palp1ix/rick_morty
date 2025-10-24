import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/data/datasource/remote_datasource.dart';
import 'package:rick_morty/data/repository/character_repository_impl.dart';
import 'package:rick_morty/domain/models/character.dart';
import 'package:rick_morty/features/home/bloc/character_cubit.dart';
import 'package:rick_morty/features/home/bloc/character_state.dart';

@RoutePage()
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Cubit for information handling and fething
  late final CharacterCubit _characterCubit;
  // Controller for handle list scrolling and pagination
  final _scrollController = ScrollController();

  @override
  void initState() {
    // FIXME: Change to context reading and DI
    // Used only for manual testing
    _characterCubit = CharacterCubit(
      CharacterRepositoryImpl(
        remoteDatasource: RemoteDatasourceImpl(
          dio: Dio(BaseOptions(baseUrl: 'https://rickandmortyapi.com/api')),
        ),
      ),
    )..fetchCharacters();
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<CharacterCubit, CharacterState>(
        bloc: _characterCubit,
        builder: (context, state) {
          return GridView.builder(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 400.0,
              mainAxisSpacing: 5.0,
              crossAxisSpacing: 5.0,
              childAspectRatio: 1,
            ),
            controller: _scrollController,
            itemCount: state.hasNextPage
                ? state.characters.length +
                      1 // +1 for loading indicator
                : state.characters.length,
            itemBuilder: (context, index) {
              if (index >= state.characters.length) {
                // We've reached the end of the list, show a loader
                return Center(child: CircularProgressIndicator());
              }
              // Display character tile
              return CharacterCard(character: state.characters[index]);
            },
          );
        },
      ),
    );
  }
}

class CharacterCard extends StatelessWidget {
  final Character character;

  const CharacterCard({super.key, required this.character});

  /// Helper function to get the color based on status
  Color _getStatusColor(String status) {
    switch (status) {
      case 'Alive':
        return Colors.green;
      case 'Dead':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      // Add some margin to space out the cards
      margin: const EdgeInsets.all(12.0),
      // Use a modern, rounded shape
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      // Use clipBehavior to ensure the image respects the rounded corners
      clipBehavior: Clip.antiAlias,
      elevation: 5,
      shadowColor: Colors.transparent,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Flexible(child: _buildImageWithStatus()),
          Flexible(child: _buildCharacterInfo(context)),
        ],
      ),
    );
  }

  /// Builds the top part of the card: Image + Status Badge
  Widget _buildImageWithStatus() {
    return Stack(
      children: [
        // The Character Image
        SizedBox(
          width: double.infinity,
          child: Image.network(
            character.image,
            fit: BoxFit.cover,
            // Show a loading indicator
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                ),
              );
            },
            // Show an error icon if the image fails to load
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
        // The Status Badge
        Positioned(
          top: 10,
          right: 10,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 5.0,
            ),
            decoration: BoxDecoration(
              color: _getStatusColor(character.status),
              borderRadius: BorderRadius.circular(12.0),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(
              character.status,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the bottom part of the card: Text Info
  Widget _buildCharacterInfo(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Character Name
          Text(
            character.name,
            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4.0),
          // Character Species
          Text(
            character.species,
            style: textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 16.0),
          // Info rows with icons
          _buildInfoRow(
            context,
            Icons.place,
            'Last Seen:',
            character.location.name,
          ),
          const SizedBox(height: 8.0),
          _buildInfoRow(
            context,
            Icons.trip_origin,
            'Origin:',
            character.origin.name,
          ),
          const SizedBox(height: 8.0),
          _buildInfoRow(
            context,
            _getGenderIcon(character.gender),
            'Gender:',
            character.gender,
          ),
        ],
      ),
    );
  }

  /// Helper widget to build a labeled info row with an icon
  Widget _buildInfoRow(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
        ),
        const SizedBox(width: 8.0),
        Text(
          label,
          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: 4.0),
        // Use Expanded to make sure long text wraps or truncates
        Expanded(
          child: Text(
            value,
            style: textTheme.bodyMedium,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }

  /// Helper to get a dynamic icon for gender
  IconData _getGenderIcon(String gender) {
    switch (gender) {
      case 'Male':
        return Icons.male;
      case 'Female':
        return Icons.female;
      case 'Genderless':
        return Icons.transgender; // or any other suitable icon
      default:
        return Icons.help_outline;
    }
  }
}
