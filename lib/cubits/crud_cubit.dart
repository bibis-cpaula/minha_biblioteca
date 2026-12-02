
import 'package:flutter_bloc/flutter_bloc.dart';
import '../states/crud_state.dart';

class CrudCubit<T> extends Cubit<CrudState<T>> {
  final Future<List<T>> Function() listar;
  final Future<void> Function(T) cadastrar;
  final Future<void> Function(T) atualizar;
  final Future<void> Function(int) excluir;

  CrudCubit({
    required this.listar,
    required this.cadastrar,
    required this.atualizar,
    required this.excluir,
  }) : super(CrudState<T>.initial());

  Future<void> carregar() async {
    emit(CrudState<T>.loading());

    try {
      final dados = await listar();
      emit(CrudState<T>.loaded(dados));
    } catch (e) {
      emit(CrudState<T>.failure(e.toString()));
    }
  }

  Future<void> adicionar(T item) async {
    try {
      await cadastrar(item);
      await carregar();
    } catch (e) {
      emit(CrudState<T>.failure(e.toString()));
    }
  }

  Future<void> editar(T item) async {
    try {
      await atualizar(item);
      await carregar();
    } catch (e) {
      emit(CrudState<T>.failure(e.toString()));
    }
  }

  Future<void> remover(int id) async {
    try {
      await excluir(id);
      await carregar();
    } catch (e) {
      emit(CrudState<T>.failure(e.toString()));
    }
  }
}
