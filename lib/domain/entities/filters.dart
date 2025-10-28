import 'package:equatable/equatable.dart';

class Filters extends Equatable {
  const Filters({this.name, this.status, this.species, this.type, this.gender});

  final String? name;
  final StatusEnum? status;
  final String? species;
  final String? type;
  final GenderEnum? gender;

  @override
  List<Object?> get props => [name, status, species, type, gender];

  Filters copyWith({
    required String? name,
    required StatusEnum? status,
    required String? species,
    required String? type,
    required GenderEnum? gender,
  }) {
    return Filters(
      name: name ?? this.name,
      status: status ?? this.status,
      species: species ?? this.species,
      type: type ?? this.type,
      gender: gender ?? this.gender,
    );
  }
}

// Enum that represent all states of character's status
enum StatusEnum { alive, dead, unknown }

// Enum that represent all states of character's gender
enum GenderEnum { male, female, genderless, unknown }
