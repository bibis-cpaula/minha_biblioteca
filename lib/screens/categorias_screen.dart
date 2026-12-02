
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/categoria_cubit.dart';
import '../models/categoria.dart';
import '../states/crud_state.dart';

class CategoriasScreen extends StatefulWidget {
  const CategoriasScreen({super.key});

  @override
  State<CategoriasScreen> createState() => _CategoriasScreenState();
}

class _CategoriasScreenState extends State<CategoriasScreen> {
  @override
  void initState() {
    super.initState();
    context.read<CategoriaCubit>().carregar();
  }

  Future<void> abrirFormulario([Categoria? categoria]) async {
    final nomeController = TextEditingController(
      text: categoria?.nome ?? '',
    );

    final formKey = GlobalKey<FormState>();

    final nome = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            categoria == null
                ? 'Cadastrar categoria'
                : 'Editar categoria',
          ),
          content: Form(
            key: formKey,
            child: TextFormField(
              controller: nomeController,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Nome da categoria',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Informe o nome da categoria';
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(
                    dialogContext,
                    nomeController.text.trim(),
                  );
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );

    nomeController.dispose();

    if (nome == null || !mounted) return;

    final cubit = context.read<CategoriaCubit>();

    final novaCategoria = Categoria(
      id: categoria?.id,
      nome: nome,
    );

    if (categoria == null) {
      await cubit.adicionar(novaCategoria);
    } else {
      await cubit.editar(novaCategoria);
    }

    if (!mounted) return;

    if (cubit.state.status == CrudStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao salvar categoria: ${cubit.state.error}'),
        ),
      );
    }
  }

  Future<void> excluirCategoria(Categoria categoria) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Excluir categoria'),
          content: Text(
            'Deseja excluir "${categoria.nome}"?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (confirmar != true || categoria.id == null || !mounted) return;

    final cubit = context.read<CategoriaCubit>();
    await cubit.remover(categoria.id!);

    if (!mounted) return;

    if (cubit.state.status == CrudStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao excluir categoria: ${cubit.state.error}'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Categorias',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<CategoriaCubit, CrudState<Categoria>>(
        builder: (context, state) {
          if (state.status == CrudStatus.loading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state.status == CrudStatus.error) {
            return Center(
              child: Text('Erro: ${state.error}'),
            );
          }

          if (state.status == CrudStatus.loaded) {
            if (state.items.isEmpty) {
              return const Center(
                child: Text('Nenhuma categoria cadastrada.'),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final categoria = state.items[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.category),
                    ),
                    title: Text(
                      categoria.nome,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    trailing: PopupMenuButton<String>(
                      onSelected: (valor) {
                        if (valor == 'editar') {
                          abrirFormulario(categoria);
                        } else if (valor == 'excluir') {
                          excluirCategoria(categoria);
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
            child: Text('Carregando categorias...'),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => abrirFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
