class Favoritos {
  String nome;
  String descricao;

  Favoritos({required this.nome, required this.descricao});

  Map<String, dynamic> toMap() {
    return {'nome': nome, 'descricao': descricao};
  }

  factory Favoritos.fromMap(Map<String, dynamic> map) {
    return Favoritos(
      nome: map['nome'] ?? '',
      descricao: map['descricao'] ?? '',
    );
  }
}
