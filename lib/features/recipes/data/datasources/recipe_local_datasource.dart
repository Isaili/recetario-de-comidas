import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/recipe_model.dart';

abstract class RecipeLocalDataSource {
  Future<List<RecipeModel>> getRecipes();
  Future<RecipeModel> getRecipeById(int id);
  Future<int> addRecipe(RecipeModel recipe);
  Future<void> updateRecipe(RecipeModel recipe);
  Future<void> deleteRecipe(int id);
  Future<List<RecipeModel>> searchRecipes(String query);
}

class RecipeLocalDataSourceImpl implements RecipeLocalDataSource {
  static const String _tableName = 'recipes';
  
  Future<Database> _getDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'recipebook.db');
    
    return await openDatabase(
      path,
      version: 2, // ✅ VERSIÓN 2 (antes era 1)
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT NOT NULL,
            ingredients TEXT NOT NULL,
            steps TEXT NOT NULL,
            category TEXT NOT NULL,
            preparationTime INTEGER NOT NULL,
            difficulty TEXT NOT NULL,
            rating REAL DEFAULT 0.0,
            createdAt TEXT NOT NULL,
            isFavorite INTEGER DEFAULT 0
          )
        ''');
        print('✅ DATASOURCE: Tabla creada (versión $version)');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        print('🔄 DATASOURCE: Migrando de versión $oldVersion a $newVersion');
        
        if (oldVersion < 2) {
          // Si había tabla vieja con imageUrl, eliminarla y recrear
          await db.execute('DROP TABLE IF EXISTS $_tableName');
          await db.execute('''
            CREATE TABLE $_tableName (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT NOT NULL,
              description TEXT NOT NULL,
              ingredients TEXT NOT NULL,
              steps TEXT NOT NULL,
              category TEXT NOT NULL,
              preparationTime INTEGER NOT NULL,
              difficulty TEXT NOT NULL,
              rating REAL DEFAULT 0.0,
              createdAt TEXT NOT NULL,
              isFavorite INTEGER DEFAULT 0
            )
          ''');
          print('✅ DATASOURCE: Tabla recreada sin imageUrl');
        }
      },
    );
  }

  @override
  Future<List<RecipeModel>> getRecipes() async {
    print('🗄️ DATASOURCE: getRecipes() INICIADO');
    try {
      final db = await _getDatabase();
      final maps = await db.query(_tableName);
      print('✅ DATASOURCE: getRecipes() - ${maps.length} recetas encontradas');
      return maps.map((map) => RecipeModel.fromJson(map)).toList();
    } catch (e) {
      print('❌ DATASOURCE: getRecipes() ERROR: $e');
      rethrow;
    }
  }

  @override
  Future<RecipeModel> getRecipeById(int id) async {
    print('🗄️ DATASOURCE: getRecipeById($id) INICIADO');
    try {
      final db = await _getDatabase();
      final maps = await db.query(
        _tableName,
        where: 'id = ?',
        whereArgs: [id],
      );
      if (maps.isEmpty) {
        print('❌ DATASOURCE: Receta $id no encontrada');
        throw Exception('Recipe not found');
      }
      print('✅ DATASOURCE: Receta $id encontrada');
      return RecipeModel.fromJson(maps.first);
    } catch (e) {
      print('❌ DATASOURCE: getRecipeById($id) ERROR: $e');
      rethrow;
    }
  }

  @override
  Future<int> addRecipe(RecipeModel recipe) async {
    print('🎯 DATASOURCE: addRecipe() INICIADO');
    print('📦 DATASOURCE: Receta: "${recipe.title}"');
    print('🔢 DATASOURCE: ID temporal: ${recipe.id}');
    print('📊 DATASOURCE: toJson(): ${recipe.toJson()}');
    
    try {
      final db = await _getDatabase();
      print('🗄️ DATASOURCE: Base de datos obtenida');
      
      print('🔄 DATASOURCE: Ejecutando db.insert()...');
      final id = await db.insert(_tableName, recipe.toJson());
      print('✅ DATASOURCE: db.insert() retornó ID REAL: $id');
      print('🎉 DATASOURCE: addRecipe() COMPLETADO - ID: $id');
      
      return id;
      
    } catch (e, stackTrace) {
      print('❌ DATASOURCE: ERROR en addRecipe(): $e');
      print('🔍 DATASOURCE: StackTrace: $stackTrace');
      
      // Manejar error de columna faltante
      if (e.toString().contains('no column named') || 
          e.toString().contains('has no column') ||
          e.toString().contains('imageUrl')) {
        
        print('⚠️ DATASOURCE: Error de columna. Forzando recreación de tabla...');
        try {
          final db = await _getDatabase();
          
          // 1. Eliminar tabla vieja
          await db.execute('DROP TABLE IF EXISTS $_tableName');
          print('✅ DATASOURCE: Tabla eliminada');
          
          // 2. Crear tabla nueva
          await db.execute('''
            CREATE TABLE $_tableName (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              title TEXT NOT NULL,
              description TEXT NOT NULL,
              ingredients TEXT NOT NULL,
              steps TEXT NOT NULL,
              category TEXT NOT NULL,
              preparationTime INTEGER NOT NULL,
              difficulty TEXT NOT NULL,
              rating REAL DEFAULT 0.0,
              createdAt TEXT NOT NULL,
              isFavorite INTEGER DEFAULT 0
            )
          ''');
          print('✅ DATASOURCE: Nueva tabla creada');
          
          // 3. Reintentar inserción
          final db2 = await _getDatabase();
          final id = await db2.insert(_tableName, recipe.toJson());
          print('✅ DATASOURCE: Segunda inserción exitosa - ID: $id');
          return id;
          
        } catch (e2) {
          print('❌ DATASOURCE: Error al recrear tabla: $e2');
          // Si todo falla, retornar ID temporal
          print('⚠️ DATASOURCE: Retornando ID temporal: ${recipe.id}');
          return recipe.id; // Retorna el ID temporal
        }
      }
      
      // Si es otro error, retornar ID temporal
      print('⚠️ DATASOURCE: Retornando ID temporal como fallback: ${recipe.id}');
      return recipe.id;
    }
  }

  @override
  Future<void> updateRecipe(RecipeModel recipe) async {
    print('✏️ DATASOURCE: updateRecipe(${recipe.id}) INICIADO');
    try {
      final db = await _getDatabase();
      await db.update(
        _tableName,
        recipe.toJson(),
        where: 'id = ?',
        whereArgs: [recipe.id],
      );
      print('✅ DATASOURCE: Receta ${recipe.id} actualizada');
    } catch (e) {
      print('❌ DATASOURCE: updateRecipe(${recipe.id}) ERROR: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteRecipe(int id) async {
    print('🗑️ DATASOURCE: deleteRecipe($id) INICIADO');
    try {
      final db = await _getDatabase();
      await db.delete(
        _tableName,
        where: 'id = ?',
        whereArgs: [id],
      );
      print('✅ DATASOURCE: Receta $id eliminada');
    } catch (e) {
      print('❌ DATASOURCE: deleteRecipe($id) ERROR: $e');
      rethrow;
    }
  }

  @override
  Future<List<RecipeModel>> searchRecipes(String query) async {
    print('🔍 DATASOURCE: searchRecipes("$query") INICIADO');
    try {
      final db = await _getDatabase();
      final maps = await db.query(
        _tableName,
        where: 'title LIKE ? OR description LIKE ?',
        whereArgs: ['%$query%', '%$query%'],
      );
      print('✅ DATASOURCE: searchRecipes - ${maps.length} resultados');
      return maps.map((map) => RecipeModel.fromJson(map)).toList();
    } catch (e) {
      print('❌ DATASOURCE: searchRecipes("$query") ERROR: $e');
      rethrow;
    }
  }
}