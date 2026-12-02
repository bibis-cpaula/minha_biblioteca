
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/editora_cubit.dart';
import '../models/editora.dart';
import '../states/crud_state.dart';

class EditorasScreen extends StatefulWidget {
  const EditorasScreen({super.key});

  @override
  State<EditorasScreen> createState() => _EditorasScreenState();
}

class _EditorasScreenState extends State<EditorasScreen> {
  @override
  void initState() {
    super.initState();
    context.read<EditoraCubit>().carregar();
  }

  Future<void> abrirFormulario([Editora? editora]) async {
    final nomeController = TextEditingController(
      text: editora?.nome ?? '',
    );

    final paisController = TextEditingController(
      text: editora?.pais ?? '',
    );

    final formKey = GlobalKey<FormState>();

    final dados = await showDialog<Map<String, String>>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(
            editora == null ? 'Cadastrar editora' : 'Editar editora',
          ),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nomeController,
                  decoration: const InputDecoration(
                    labelText: 'Nome da editora',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Informe o nome da editora';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: paisController,
                  decoration: const InputDecoration(
                    labelText: 'País',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Informe o país';
                    }
                    return null;
                  },
                ),
              ],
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
                  Navigator.pop(dialogContext, {
                    'nome': nomeController.text.trim(),
                    'pais': paisController.text.trim(),
                  });
                }
              },
              child: const Text('Salvar'),
            ),
          ],
        );
      },
    );

    nomeController.dispose();
    paisController.dispose();

    if (dados == null || !mounted) return;

    final cubit = context.read<EditoraCubit>();

    final novaEditora = Editora(
      id: editora?.id,
      nome: dados['nome']!,
      pais: dados['pais']!,
    );

    if (editora == null) {
      await cubit.adicionar(novaEditora);
    } else {
      await cubit.editar(novaEditora);
    }

    if (!mounted) return;

    if (cubit.state.status == CrudStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao salvar editora: ${cubit.state.error}'),
        ),
      );
    }
  }

  Future<void> excluirEditora(Editora editora) async {
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Excluir editora'),
          content: Text(
            'Deseja excluir "${editora.nome}"?',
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

    if (confirmar != true || editora.id == null || !mounted) return;

    final cubit = context.read<EditoraCubit>();
    await cubit.remover(editora.id!);

    if (!mounted) return;

    if (cubit.state.status == CrudStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao excluir editora: ${cubit.state.error}'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Editoras',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<EditoraCubit, CrudState<Editora>>(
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
                child: Text('Nenhuma editora cadastrada.'),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.items.length,
              itemBuilder: (context, index) {
                final editora = state.items[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: const CircleAvatar(
                      child: Icon(Icons.business),
                    ),
                    title: Text(
                      editora.nome,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(editora.pais),
                    trailing: PopupMenuButton<String>(
                      onSelected: (valor) {
                        if (valor == 'editar') {
                          abrirFormulario(editora);
                        } else if (valor == 'excluir') {
                          excluirEditora(editora);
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
            child: Text('Carregando editoras...'),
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

