part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

final class InitController extends HomeEvent {
  final ScrollController controller;

  const InitController({required this.controller});

  @override
  List<Object> get props => [controller];
}

final class LoadData extends HomeEvent {}