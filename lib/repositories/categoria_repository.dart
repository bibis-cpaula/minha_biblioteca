
import '../database/database_helper.dart';
import '../models/categoria.dart';

class CategoriaRepository {
  final DatabaseHelper databaseHelper = DatabaseHelper.instance;

  // Listar categorias
  Future<List<Categoria>> listar() async {
    final db = await databaseHelper.database;

    final resultado = await db.query('categorias');

    return resultado.map((map) => Categoria.fromMap(map)).toList();
  }

  // Cadastrar categoria
  Future<void> cadastrar(Categoria categoria) async {
    final db = await databaseHelper.database;

    await db.insert('categorias', categoria.toMap());
  }

  // Atualizar categoria
  Future<void> atualizar(Categoria categoria) async {
    final db = await databaseHelper.database;

    await db.update(
      'categorias',
      categoria.toMap(),
      where: 'id = ?',
      whereArgs: [categoria.id],
    );
  }

  // Excluir categoria
  Future<void> excluir(int id) async {
    final db = await databaseHelper.database;

    await db.delete(
      'categorias',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
