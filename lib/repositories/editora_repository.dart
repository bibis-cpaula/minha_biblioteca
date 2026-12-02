
import '../database/database_helper.dart';
import '../models/editora.dart';

class EditoraRepository {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;

  // Listar editoras
  Future<List<Editora>> listar() async {
    final db = await databaseHelper.database;

    final resultado = await db.query('editoras');

    return resultado.map((map) => Editora.fromMap(map)).toList();
  }

  // Cadastrar editora
  Future<void> cadastrar(Editora editora) async {
    final db = await databaseHelper.database;

    await db.insert('editoras', editora.toMap());
  }

  // Atualizar editora
  Future<void> atualizar(Editora editora) async {
    final db = await databaseHelper.database;

    await db.update(
      'editoras',
      editora.toMap(),
      where: 'id = ?',
      whereArgs: [editora.id],
    );
  }

  // Excluir editora
  Future<void> excluir(int id) async {
    final db = await databaseHelper.database;

    await db.delete(
      'editoras',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
