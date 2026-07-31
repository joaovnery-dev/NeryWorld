class Historico {
  String nome;
  DateTime data;
  Historico({required this.nome, required this.data});

  Map<String, dynamic> toMap() {
    //ele retorna um mapa com os dados do historico, para que eu possa salvar no firebase
    return {'nome': nome, 'data': data.toIso8601String()};
  }

  factory Historico.fromMap(Map<String, dynamic> map) {
    //ele cria um objeto Historico a partir de um mapa, para que eu possa recuperar os dados do firebase
    return Historico(
      nome: map['nome'] ?? '',
      data: DateTime.parse(map['data'] ?? DateTime.now().toIso8601String()),
    );
  }
}
