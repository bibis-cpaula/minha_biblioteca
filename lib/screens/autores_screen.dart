import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/autor_cubit.dart';
import '../states/crud_state.dart';
import '../models/autor.dart';
import 'autor_form_screen.dart';

class AutoresScreen extends StatefulWidget {
  const AutoresScreen({super.key});

  @override
  State<AutoresScreen> createState() => _AutoresScreenState();
}

class _AutoresScreenState extends State<AutoresScreen> {

  @override
  void initState() {
    super.initState();

    context.read<AutorCubit>().carregar();
  }

  // Abrir formulário de cadastro ou edição
  Future<void> abrirFormulario([Autor? autor]) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AutorFormScreen(autor: autor),
      ),
    );

    if (!mounted) return;

    context.read<AutorCubit>().carregar();
  }

  // Confirmar exclusão
  Future<void> excluirAutor(Autor autor) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir autor'),
          content: Text(
            'Deseja realmente excluir ${autor.nome}?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (confirmar == true && autor.id != null) {
      if (!mounted) return;

      await context.read<AutorCubit>().remover(autor.id!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Autores',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: BlocBuilder<AutorCubit, CrudState<Autor>>(
        builder: (context, state) {

          // Estado de carregamento
          if (state.status == CrudStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Estado de erro
          if (state.status == CrudStatus.error) {
            return Center(
              child: Text('Erro: ${state.error}'),
            );
          }

          // Estado carregado
          if (state.status == CrudStatus.loaded) {

            if (state.items.isEmpty) {
              return const Center(
                child: Text(
                  'Nenhum autor cadastrado.',
                  style: TextStyle(fontSize: 16),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final autor = state.items[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.person),
                    ),

                    title: Text(
                      autor.nome,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Text(
                      autor.cidadeNascimento ?? 'Cidade não informada',
                    ),

                    trailing: PopupMenuButton<String>(
                      onSelected: (valor) {
                        if (valor == 'editar') {
                          abrirFormulario(autor);
                        }

                        if (valor == 'excluir') {
                          excluirAutor(autor);
                        }
                      },

                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'editar',
                          child: Text('Editar'),
                        ),
                        const PopupMenuItem(
                          value: 'excluir',
                          child: Text('Excluir'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return const Center(
            child: Text('Carregue os autores.'),
          );
        },
      ),

      // Botão para adicionar autor
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
