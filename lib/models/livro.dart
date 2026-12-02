class Livro {
  final int? id;
  final String titulo;
  final String? ano;
  final String? autorld;
  final String? categoriald;
  final String? fotoCapa;

  Livro({
    this.id,
    required this.titulo,
    this.ano,
    this.autorld,
    this.categoriald,
    this.fotoCapa,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'ano': ano,
      'autor': autorld,
      'categoria': categoriald,
    };
  }

  factory Livro.fromMap(Map<String, dynamic> map) {
    return Livro(
      id: map['id'],
      titulo: map['titulo'],
      ano: map['ano'],
      autorld: map['autor'],
      categoriald: map['categoria'],
    );
  }
}