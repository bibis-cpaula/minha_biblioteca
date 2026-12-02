
import 'crud_cubit.dart';
import '../models/editora.dart';
import '../repositories/editora_repository.dart';

class EditoraCubit extends CrudCubit<Editora> {
  EditoraCubit(EditoraRepository repository)
      : super(
          listar: repository.listar,
          cadastrar: repository.cadastrar,
          atualizar: repository.atualizar,
          excluir: repository.excluir,
        );
}
