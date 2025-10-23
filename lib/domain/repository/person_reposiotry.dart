// Interface for rick and morty's persons
import 'package:rick_morty/domain/models/person.dart';

abstract interface class PersonRepository {
  Future<List<Person>> getPersonList();
}
