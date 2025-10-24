import 'dart:convert';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:rick_morty/domain/entities/character.dart';

// The contract for our local data source.
// The repository will depend on this abstraction, not the concrete implementation.
abstract class FavoriteLocalDataSource {
  /// Saves a character to the local database.
  /// If the character (by id) already exists, it will be replaced.
  Future<void> saveFavoriteCharacter(Character character);

  /// Removes a character from the local database using its ID.
  Future<void> removeFavoriteCharacter(int characterId);

  /// Retrieves all favorite characters, ordered by when they were added (most recent first).
  Future<List<Character>> getFavoriteCharacters();

  /// Checks if a character with the given ID is already in the favorites.
  Future<bool> isFavorite(int characterId);

  /// Clears all favorite characters from the database.
  Future<void> clearAllFavorites();
}

// The concrete implementation using sqflite.
class FavoriteLocalDataSourceImpl implements FavoriteLocalDataSource {
  // Constants for database and table details.
  static const _dbName = 'favorite.db';
  static const _tableName = 'favorite_characters';
  static const _dbVersion = 1;

  // A singleton instance of the database.
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // Initializes the database, creating it if it doesn't exist.
  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
    );
  }

  // This method is called only once when the database is first created.
  Future<void> _onCreate(Database db, int version) async {
    // Schema to store flattened character data.
    await db.execute('''
      CREATE TABLE $_tableName (
        id INTEGER PRIMARY KEY NOT NULL,
        name TEXT NOT NULL,
        status TEXT NOT NULL,
        species TEXT NOT NULL,
        type TEXT NOT NULL,
        gender TEXT NOT NULL,
        origin_name TEXT NOT NULL,
        origin_url TEXT NOT NULL,
        location_name TEXT NOT NULL,
        location_url TEXT NOT NULL,
        image TEXT NOT NULL,
        episode TEXT NOT NULL,
        url TEXT NOT NULL,
        created TEXT NOT NULL,
        timestamp INTEGER NOT NULL
      )
    ''');
  }

  /// Converts a Character entity to a Map for sqflite.
  Map<String, dynamic> _characterToMap(Character character) {
    return {
      'id': character.id,
      'name': character.name,
      'status': character.status,
      'species': character.species,
      'type': character.type,
      'gender': character.gender,
      'origin_name': character.origin.name,
      'origin_url': character.origin.url,
      'location_name': character.location.name,
      'location_url': character.location.url,
      'image': character.image,
      'episode': jsonEncode(character.episode), // Store List<String> as JSON
      'url': character.url,
      'created': character.created.toIso8601String(), // Store DateTime as String
      'timestamp': DateTime.now().millisecondsSinceEpoch,
    };
  }

  /// Converts a Map from sqflite back to a Character entity.
  Character _mapToCharacter(Map<String, dynamic> map) {
    return Character(
      id: map['id'] as int,
      name: map['name'] as String,
      status: map['status'] as String,
      species: map['species'] as String,
      type: map['type'] as String,
      gender: map['gender'] as String,
      origin: CharacterLocation(
        name: map['origin_name'] as String,
        url: map['origin_url'] as String,
      ),
      location: CharacterLocation(
        name: map['location_name'] as String,
        url: map['location_url'] as String,
      ),
      image: map['image'] as String,
      episode: (jsonDecode(map['episode']) as List).cast<String>(),
      url: map['url'] as String,
      created: DateTime.parse(map['created'] as String),
    );
  }

  @override
  Future<void> saveFavoriteCharacter(Character character) async {
    final db = await database;
    final map = _characterToMap(character);

    await db.insert(
      _tableName,
      map,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  @override
  Future<void> removeFavoriteCharacter(int characterId) async {
    final db = await database;
    await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [characterId],
    );
  }

  @override
  Future<List<Character>> getFavoriteCharacters() async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      orderBy: 'timestamp DESC', // Order by most recently added
    );

    if (maps.isEmpty) {
      return [];
    }

    // Convert the List<Map> to a List<Character>
    return List.generate(maps.length, (i) {
      return _mapToCharacter(maps[i]);
    });
  }

  @override
  Future<bool> isFavorite(int characterId) async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [characterId],
      limit: 1,
    );
    return maps.isNotEmpty;
  }

  @override
  Future<void> clearAllFavorites() async {
    final db = await database;
    await db.delete(_tableName);
  }
}