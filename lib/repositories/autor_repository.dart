
import '../database/database_helper.dart';
import '../models/autor.dart';

class AutorRepository {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;

  // Listar autores
  Future<List<Autor>> listar() async {
    final db = await databaseHelper.database;

    final resultado = await db.query('autores');

    return resultado.map((map) => Autor.fromMap(map)).toList();
  }

  // Cadastrar autor
  Future<void> cadastrar(Autor autor) async {
    final db = await databaseHelper.database;

    await db.insert('autores', autor.toMap());
  }

  // Atualizar autor
  Future<void> atualizar(Autor autor) async {
    final db = await databaseHelper.database;

    await db.update(
      'autores',
      autor.toMap(),
      where: 'id = ?',
      whereArgs: [autor.id],
    );
  }

  // Excluir autor
  Future<void> excluir(int id) async {
    final db = await databaseHelper.database;

    await db.delete(
      'autores',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
