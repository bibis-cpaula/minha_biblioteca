class Autor {
  final int? id;
  final String nome;
  final String? dataNascimento;
  final String? cidadeNascimento;
  final String? paisNascimento;

  Autor({
    this.id,
    required this.nome,
    this.dataNascimento,
    this.cidadeNascimento,
    this.paisNascimento,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nome': nome,
      'data_nascimento': dataNascimento,
      'cidade_nascimento': cidadeNascimento,
      'pais_nascimento': paisNascimento,
    };
  }

  factory Autor.fromMap(Map<String, dynamic> map) {
    return Autor(
      id: map['id'],
      nome: map['nome'],
      dataNascimento: map['data_nascimento'],
      cidadeNascimento: map['cidade_nascimento'],
      paisNascimento: map['pais_nascimento'],
    );
  }
}