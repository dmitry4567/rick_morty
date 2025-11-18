import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/features/favorite/presentation/bloc/favorite_bloc.dart';
import 'package:rick_morty/features/home/domain/entity/character.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CharacterCart extends StatefulWidget {
  const CharacterCart({super.key, required this.character});

  final Character character;

  @override
  State<CharacterCart> createState() => _CharacterCartState();
}

class _CharacterCartState extends State<CharacterCart> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
            child: Stack(
              children: [
                CachedNetworkImage(
                  imageUrl: widget.character.image,
                  width: double.infinity,
                  height: 178.5,
                  fit: BoxFit.cover,
                ),
                Align(
                  alignment: AlignmentGeometry.topRight,
                  child: BlocBuilder<FavoriteBloc, FavoriteState>(
                    builder: (context, state) {
                      bool isFavorite = context
                          .read<FavoriteBloc>()
                          .isFavoriteCharacter(characterId: widget.character.id)
                          .getOrElse(() => false);

                      return IconButton(
                        onPressed: () {
                          if (!isFavorite) {
                            print("add event");

                            isFavorite = true;
                            setState(() {});

                            context.read<FavoriteBloc>().add(
                              AddFavoriteEvent(character: widget.character),
                            );
                          } else {
                            print("delete event");

                            isFavorite = false;
                            setState(() {});

                            context.read<FavoriteBloc>().add(
                              DeleteFavoriteEvent(
                                characterId: widget.character.id,
                              ),
                            );
                          }
                        },
                        icon: isFavorite
                            ? const Icon(
                                Icons.star,
                                color: Colors.yellowAccent,
                                size: 30,
                              )
                            : Icon(
                                Icons.star_outline,
                                color: Colors.white,
                                size: 30,
                              ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2, left: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 2),
                Text(
                  widget.character.name,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "Status: ${widget.character.status}",
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      "Species: ${widget.character.species}",
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
