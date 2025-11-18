part of 'favorite_bloc.dart';

class FavoriteState extends Equatable {
  final List<Character> favorites;

  const FavoriteState({required this.favorites});

  FavoriteState copyWith({List<Character>? favorites}) {
    return FavoriteState(favorites: favorites ?? this.favorites);
  }

  @override
  List<Object?> get props => [favorites];
}
