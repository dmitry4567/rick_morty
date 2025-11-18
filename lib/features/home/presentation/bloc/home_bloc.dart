import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';
import 'package:rick_morty/features/home/domain/usecases/get_characters.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetCharacters getCharacters;
  late ScrollController scrollController;

  int numberPage = 1;

  HomeBloc({required this.getCharacters})
    : super(HomeState(characters: [], currentPage: 1, hasReachedMax: false)) {
    on<InitController>((event, emit) async {
      scrollController = event.controller;

      scrollController.addListener(_onScroll);
    });

    on<LoadData>((event, emit) async {
      if (state.isLoading || state.hasReachedMax) return;

      emit(state.copyWith(isLoading: true));

      final result = await getCharacters(GetCharactersParams(page: numberPage));

      result.fold(
        (e) {
          emit(state.copyWith(isLoading: false));
        },
        (data) {
          emit(
            state.copyWith(
              characters: List.of(state.characters)..addAll(data),
              currentPage: numberPage,
              hasReachedMax: data.isEmpty,
              isLoading: false,
            ),
          );
        },
      );
    });
  }

  void _onScroll() {
    if (_shouldLoadMore()) {
      numberPage++;
      
      add(LoadData());
    }
  }

  bool _shouldLoadMore() {
    if (state.isLoading || state.hasReachedMax) return false;

    if (scrollController.hasClients &&
        scrollController.position.maxScrollExtent > 0) {
      final currentPosition = scrollController.offset;
      final maxPosition = scrollController.position.maxScrollExtent;

      return currentPosition >= maxPosition - 200;
    }

    return false;
  }

  @override
  Future<void> close() {
    scrollController.removeListener(_onScroll);
    scrollController.dispose();
    return super.close();
  }
}
