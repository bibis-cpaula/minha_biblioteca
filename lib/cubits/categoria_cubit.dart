
import 'crud_cubit.dart';
import '../models/categoria.dart';
import '../repositories/categoria_repository.dart';

class CategoriaCubit extends CrudCubit<Categoria> {
  CategoriaCubit(CategoriaRepository repository)
      : super(
          listar: repository.listar,
          cadastrar: repository.cadastrar,
          atualizar: repository.atualizar,
          excluir: repository.excluir,
        );
}
