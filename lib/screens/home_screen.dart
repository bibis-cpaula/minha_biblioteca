
import 'package:material_ui/material_ui.dart';

import 'autores_screen.dart';
import 'livros_screen.dart';
import 'categorias_screen.dart';
import 'editoras_screen.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Minha Biblioteca',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bem-vinda!',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Organize sua coleção de livros.',
              style: TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            const Text(
              'Gerenciar biblioteca',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                
children: [
  menuCard(
    context,
    'Livros',
    Icons.menu_book,
    () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const LivrosScreen(),
        ),
      );S
    },
  ),

  menuCard(
    context,
    'Autores',
    Icons.person,
    () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const AutoresScreen(),
        ),
      );
    },
  ),

  menuCard(
    context,
    'Categorias',
    Icons.category,
    () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const CategoriasScreen(),
        ),
      );
    },
  ),

  menuCard(
    context,
    'Editoras',
    Icons.business,
    () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const EditorasScreen(),
        ),
      );
    },
  ),
],

        ),
      ),
    );
  }

  Widget menuCard(
    BuildContext context,
    String titulo,
    IconData icone,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icone,
              size: 45,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            Text(
              titulo,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
