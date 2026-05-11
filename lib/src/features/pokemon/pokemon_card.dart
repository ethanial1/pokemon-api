import 'package:flutter/material.dart';
import 'package:pokemon/src/models/pokemon_model.dart';

class PokemonCard extends StatelessWidget {
  final PokemonModel data;
  const PokemonCard({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(child: Column(children: [Text(data.name)]));
  }
}
