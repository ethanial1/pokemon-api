class PokemonRes {
  final int count;
  final List<PokemonModel> results;

  PokemonRes({required this.results, required this.count});

  factory PokemonRes.fromJson(Map<String, dynamic> json) {
    return PokemonRes(
      count: json['count'],
      results: List.from(
        json['results'].map((item) => PokemonModel.fromJson(item)),
      ),
    );
  }
}

class PokemonModel {
  // final int id;
  final String name;
  final String url;

  PokemonModel({required this.name, required this.url});

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    return PokemonModel(name: json['name'], url: json['url']);
  }
}
