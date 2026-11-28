import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/app_sized_box.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/features/componnents/search_bar.dart';
import 'package:alhanove_travel/features/home/controller/home_screen_cubit.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HomeScreenCubit>(),

      child: Builder(
        builder: (context) {
          return RefreshIndicator(
            onRefresh: () async {
              HomeScreenCubit.get(context).getAllBrands();
              HomeScreenCubit.get(context).getAllSliders();
              HomeScreenCubit.get(context).getAllBodyShapes();
            },
            child: Scaffold(
             
              body: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          child: AppSearchBar(
                            controller: _searchController,
                            readOnly: true,
                            onTap: () {
                              // Navigator.pushNamed(
                              //   context,
                              //   Routes.searchCarsScreen,
                              // );
                            },
                            onTapIconButton: () {
                              // Navigator.pushNamed(
                              //   context,
                              //   Routes.searchCarsScreen,
                              // );
                            },
                          ),
                        ),
                     
                        AppSizedBox.h3,
                      ],
                    ),
                  ),
                  
                  SliverToBoxAdapter(child: AppSizedBox.h3),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
