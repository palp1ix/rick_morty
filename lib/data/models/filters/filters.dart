class Filters {
  const Filters({this.name, this.status, this.species, this.type, this.gender});

  final String? name;
  final StatusEnum? status;
  final String? species;
  final String? type;
  final GenderEnum? gender;
}

// Enum that represent all states of character's status
enum StatusEnum { alive, dead, unknown }

// Enum that represent all states of character's gender
enum GenderEnum { male, female, genderless, unknown }
