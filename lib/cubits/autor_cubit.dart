
import 'crud_cubit.dart';
import '../models/autor.dart';
import '../repositories/autor_repository.dart';

class AutorCubit extends CrudCubit<Autor> {
  AutorCubit(AutorRepository repository)
      : super(
          listar: repository.listar,
          cadastrar: repository.cadastrar,
          atualizar: repository.atualizar,
          excluir: repository.excluir,
        );
}
