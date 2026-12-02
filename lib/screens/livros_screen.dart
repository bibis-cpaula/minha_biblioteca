import 'package:material_ui/material_ui.dart';


class LivrosScreen extends StatelessWidget {
  const LivrosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Livros'),
      ),
      body: const Center(
        child: Text(
          'Nenhum livro cadastrado.',
          style: TextStyle(fontSize: 18),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
