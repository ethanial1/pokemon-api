import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pokemon/src/bloc/pokemon/pokemon_bloc.dart';
import 'package:pokemon/src/features/pokemon/pokemon_card.dart';
import 'package:pokemon/src/utils/request_enum.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text('Pokemon'),

          Expanded(
            child: BlocProvider(
              create: (_) => PokemonBloc()..add(GetPokemos()),
              child: BlocBuilder<PokemonBloc, PokemonState>(
                builder: (context, state) {
                  if (state.state == RequestEnum.loading) {
                    return CircularProgressIndicator();
                  }

                  if (state.state == RequestEnum.error) {
                    return Text(state.message);
                  }

                  return ListView.builder(
                    itemCount: state.list.length,
                    itemBuilder: (context, index) {
                      final item = state.list[index];
                      return PokemonCard(data: item);
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
