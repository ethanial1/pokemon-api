import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:pokemon/src/models/pokemon_model.dart';
import 'package:pokemon/src/service/index.dart';
import 'package:pokemon/src/utils/request_enum.dart';

part 'pokemon_events.dart';
part 'pokemon_state.dart';

class PokemonBloc extends Bloc<PokemonEvents, PokemonState> {
  PokemonBloc() : super(PokemonState(list: [])) {
    on<GetPokemos>(_getPokemos);
  }

  _getPokemos(GetPokemos event, Emitter<PokemonState> emit) async {
    emit(state.copyWith(state: RequestEnum.loading));

    final res = await pokemonSer.getList();
    if (res.count <= 0) {
      return emit(
        state.copyWith(
          state: RequestEnum.error,
          message: 'Ocurrio un error al mostrar los datos',
        ),
      );
    }

    emit(state.copyWith(state: RequestEnum.success, list: res.results));
  }
}
