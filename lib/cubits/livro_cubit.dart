
import 'crud_cubit.dart';
import '../models/livro.dart';
import '../repositories/livro_repository.dart';

class LivroCubit extends CrudCubit<Livro> {
  LivroCubit(LivroRepository repository)
      : super(
          listar: repository.listar,
          cadastrar: repository.cadastrar,
          atualizar: repository.atualizar,
          excluir: repository.excluir,
        );
}
