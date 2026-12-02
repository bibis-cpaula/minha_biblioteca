
import 'package:flutter_test/flutter_test.dart';
import 'package:minha_biblioteca/main.dart';

void main() {
  testWidgets('Aplicativo Minha Biblioteca abre corretamente',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MinhaBibliotecaApp());

    expect(find.text('Minha Biblioteca'), findsOneWidget);
    expect(find.text('Bem-vinda!'), findsOneWidget);
    expect(find.text('Autores'), findsOneWidget);
    expect(find.text('Categorias'), findsOneWidget);
    expect(find.text('Editoras'), findsOneWidget);
    expect(find.text('Livros'), findsOneWidget);
  });
}
