import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty/features/home/presentation/bloc/home_bloc.dart';
import 'package:rick_morty/features/home/presentation/widget/character_cart.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController controller = ScrollController();

  @override
  void initState() {
    super.initState();

    context.read<HomeBloc>().add(InitController(controller: controller));
    context.read<HomeBloc>().add(LoadData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white70,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text("Главная", style: TextStyle(color: Colors.black)),
        leading: IconButton(onPressed: (){}, icon: Icon(Icons.face)),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 15, right: 15),
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state.characters.isNotEmpty) {
              return CustomScrollView(
                controller: controller,
                slivers: [
                  SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 15.0,
                      childAspectRatio: 0.62,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) =>
                          CharacterCart(character: state.characters[index]),
                      childCount: state.characters.length,
                    ),
                  ),
                ],
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }
}
