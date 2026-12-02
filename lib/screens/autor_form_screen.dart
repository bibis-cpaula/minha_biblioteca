
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/autor_cubit.dart';
import '../models/autor.dart';
import '../states/crud_state.dart';

class AutorFormScreen extends StatefulWidget {
  final Autor? autor;

  const AutorFormScreen({
    super.key,
    this.autor,
  });

  @override
  State<AutorFormScreen> createState() => _AutorFormScreenState();
}

class _AutorFormScreenState extends State<AutorFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nomeController;
  late TextEditingController nascimentoController;
  late TextEditingController cidadeController;
  late TextEditingController paisController;

  bool salvando = false;

  @override
  void initState() {
    super.initState();

    nomeController = TextEditingController(
      text: widget.autor?.nome ?? '',
    );

    nascimentoController = TextEditingController(
      text: widget.autor?.dataNascimento ?? '',
    );

    cidadeController = TextEditingController(
      text: widget.autor?.cidadeNascimento ?? '',
    );

    paisController = TextEditingController(
      text: widget.autor?.paisNascimento ?? '',
    );
  }

  @override
  void dispose() {
    nomeController.dispose();
    nascimentoController.dispose();
    cidadeController.dispose();
    paisController.dispose();

    super.dispose();
  }

  Future<void> salvar() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      salvando = true;
    });

    final autor = Autor(
      id: widget.autor?.id,
      nome: nomeController.text.trim(),
      dataNascimento: nascimentoController.text.trim(),
      cidadeNascimento: cidadeController.text.trim(),
      paisNascimento: paisController.text.trim(),
    );

    final cubit = context.read<AutorCubit>();

    try {
      if (widget.autor == null) {
        await cubit.adicionar(autor);
      } else {
        await cubit.editar(autor);
      }

      if (!mounted) return;

      if (cubit.state.status == CrudStatus.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Erro ao salvar: ${cubit.state.error}',
            ),
          ),
        );
      } else {
        Navigator.pop(context);
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao salvar autor: $e'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          salvando = false;
        });
      }
    }
  }

  Widget campo(
    String titulo,
    TextEditingController controller, {
    bool obrigatorio = false,
    String? dica,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: titulo,
          hintText: dica,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          prefixIcon: const Icon(Icons.edit),
        ),
        validator: (value) {
          if (obrigatorio &&
              (value == null || value.trim().isEmpty)) {
            return 'Este campo é obrigatório';
          }

          return null;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.autor != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          editando ? 'Editar autor' : 'Cadastrar autor',
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 15),

              const Icon(
                Icons.person_add_alt_1,
                size: 75,
                color: Color(0xFF65558F),
              ),

              const SizedBox(height: 15),

              Text(
                editando
                    ? 'Atualize os dados do autor'
                    : 'Preencha os dados do autor',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              campo(
                'Nome completo',
                nomeController,
                obrigatorio: true,
                dica: 'Digite o nome do autor',
              ),

              campo(
                'Data de nascimento',
                nascimentoController,
                dica: 'Ex.: 14/02/1980',
              ),

              campo(
                'Cidade de nascimento',
                cidadeController,
                dica: 'Digite a cidade',
              ),

              campo(
                'País de nascimento',
                paisController,
                dica: 'Digite o país',
              ),

              const SizedBox(height: 10),

              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: salvando ? null : salvar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF65558F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  child: salvando
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : Text(
                          editando
                              ? 'Salvar alterações'
                              : 'Cadastrar autor',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
