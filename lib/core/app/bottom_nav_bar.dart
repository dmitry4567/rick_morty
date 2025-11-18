import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:rick_morty/core/router/app_router.dart';

@RoutePage()
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(
        children: [
          AutoTabsScaffold(
            backgroundColor: Colors.transparent,
            routes: const [HomeRoute(), FavoriteRoute()],
            bottomNavigationBuilder: (_, tabsRouter) {
              return Theme(
                data: ThemeData(splashColor: Colors.transparent),
                child: SizedBox(
                  height: MediaQuery.of(context).padding.bottom + 64,
                  child: BottomNavigationBar(
                    iconSize: 32,
                    currentIndex: tabsRouter.activeIndex,
                    onTap: (index) {
                      if (tabsRouter.activeIndex == index) {
                        tabsRouter.stackRouterOfIndex(index)?.popUntilRoot();
                      } else {
                        tabsRouter.setActiveIndex(index);
                      }
                    },
                    type: BottomNavigationBarType.fixed,
                    backgroundColor: Colors.black,
                    elevation: 0,
                    items: [
                      BottomNavigationBarItem(
                        icon: Icon(
                          size: 30,
                          tabsRouter.activeIndex == 0
                              ? Icons.home
                              : Icons.home_outlined,
                          color: tabsRouter.activeIndex == 0
                              ? Colors.white
                              : const Color(0xff666666),
                        ),
                        label: '',
                      ),
                      BottomNavigationBarItem(
                        icon: Icon(
                          size: 30,
                          tabsRouter.activeIndex == 1
                              ? Icons.star
                              : Icons.star_outline,
                          color: tabsRouter.activeIndex == 1
                              ? Colors.white
                              : const Color(0xff666666),
                        ),
                        label: '',
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
