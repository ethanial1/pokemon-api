part of 'pokemon_bloc.dart';

class PokemonState extends Equatable {
  final List<PokemonModel> list;
  final RequestEnum state;
  final String message;

  const PokemonState({
    required this.list,
    this.state = RequestEnum.loading,
    this.message = '',
  });

  @override
  List<Object?> get props => [list, state, message];

  copyWith({List<PokemonModel>? list, RequestEnum? state, String? message}) {
    return PokemonState(
      list: list ?? this.list,
      state: state ?? this.state,
      message: message ?? this.message,
    );
  }
}
