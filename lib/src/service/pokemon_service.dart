import 'package:dio/dio.dart';
import 'package:pokemon/src/models/pokemon_model.dart';

class PokemonService {
  late final Dio dio;

  PokemonService() {
    dio = Dio(BaseOptions(baseUrl: 'https://pokeapi.co/api/v2'));
  }

  Future<PokemonRes> getList() async {
    try {
      final res = await dio.get('/pokemon?limit=100');

      if (res.statusCode == 200) return PokemonRes.fromJson(res.data);

      return PokemonRes(results: [], count: 0);
    } catch (e) {
      return PokemonRes(count: 0, results: []);
    }
  }

  Future<void> getDetails(int id) async {}
}
