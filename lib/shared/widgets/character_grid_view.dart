import 'package:flutter/material.dart';
import 'package:rick_morty/domain/entities/character.dart';
import 'package:rick_morty/features/home/widgets/character_card.dart';

/// Displays the grid of characters and handles the pagination loader
class CharacterGridView extends StatelessWidget {
  const CharacterGridView({
    super.key,
    required this.characters,
    required this.hasNextPage,
  });

  final List<Character> characters;
  final bool hasNextPage;

  @override
  Widget build(BuildContext context) {
    return SliverGrid.builder(
      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 220,
        mainAxisSpacing: 12.0,
        crossAxisSpacing: 12.0,
        childAspectRatio: 0.63, // Adjust for a slightly taller card
      ),
      itemCount: hasNextPage
          ? characters.length +
                1 // +1 for loading indicator
          : characters.length,
      itemBuilder: (context, index) {
        if (index >= characters.length) {
          // Reached end of list, show pagination loader
          return const Center(child: CircularProgressIndicator.adaptive());
        }
        // Display character tile
        return CharacterCard(character: characters[index]);
      },
    );
  }
}
