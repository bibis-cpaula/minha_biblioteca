class Editora {
  final int? id;
  final String nome;
  final String? paisNascimento;

  Editora({
    this.id,
    required this.nome,
    this.paisNascimento,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'pais_nascimento': paisNascimento,
    };
  }

  factory Editora.fromMap(Map<String, dynamic> map) {
    return Editora(
      id: map['id'],
      nome: map['nome'],
      paisNascimento: map['pais_nascimento'],
    );
  }
}