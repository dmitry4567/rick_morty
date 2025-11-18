part of 'home_bloc.dart';

class HomeState extends Equatable {
  final List<Character> characters;
  final int currentPage;
  final bool hasReachedMax;
  final bool isLoading;

  const HomeState({
    required this.characters,
    required this.currentPage,
    required this.hasReachedMax,
    this.isLoading = false,
  });

  HomeState copyWith({
    List<Character>? characters,
    int? currentPage,
    bool? hasReachedMax,
    bool? isLoading,
  }) {
    return HomeState(
      characters: characters ?? this.characters,
      currentPage: currentPage ?? this.currentPage,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoading: isLoading ?? this.isLoading,
    );
  }
  
  @override
  List<Object?> get props => [characters];
}