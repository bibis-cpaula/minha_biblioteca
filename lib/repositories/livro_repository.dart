
import '../database/database_helper.dart';
import '../models/livro.dart';

class LivroRepository {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;

  // Listar livros
  Future<List<Livro>> listar() async {
    final db = await databaseHelper.database;

    final resultado = await db.query('livros');

    return resultado.map((map) => Livro.fromMap(map)).toList();
  }

  // Cadastrar livro
  Future<void> cadastrar(Livro livro) async {
    final db = await databaseHelper.database;

    await db.insert('livros', livro.toMap());
  }

  // Atualizar livro
  Future<void> atualizar(Livro livro) async {
    final db = await databaseHelper.database;

    await db.update(
      'livros',
      livro.toMap(),
      where: 'id = ?',
      whereArgs: [livro.id],
    );
  }

  // Excluir livro
  Future<void> excluir(int id) async {
    final db = await databaseHelper.database;

    await db.delete(
      'livros',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
