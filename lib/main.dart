
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubits/autor_cubit.dart';
import 'cubits/categoria_cubit.dart';
import 'cubits/editora_cubit.dart';
import 'cubits/livro_cubit.dart';

import 'repositories/autor_repository.dart';
import 'repositories/categoria_repository.dart';
import 'repositories/editora_repository.dart';
import 'repositories/livro_repository.dart';

import 'screens/home_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:sqflite/sqflite.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  runApp(const MinhaBibliotecaApp());
}

class MinhaBibliotecaApp extends StatelessWidget {
  const MinhaBibliotecaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AutorCubit(AutorRepository()),
        ),
        BlocProvider(
          create: (_) => CategoriaCubit(CategoriaRepository()),
        ),
        BlocProvider(
          create: (_) => EditoraCubit(EditoraRepository()),
        ),
        BlocProvider(
          create: (_) => LivroCubit(LivroRepository()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Minha Biblioteca',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF65558F),
          ),
          scaffoldBackgroundColor: const Color(0xFFF8F7FB),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFF8F7FB),
            elevation: 0,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
