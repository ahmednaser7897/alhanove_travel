import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/app_assets.dart';
import 'package:injectable/injectable.dart';

import '../../home/view/screens/home_screen.dart';

import 'main_screen_state.dart';

@injectable
class MainScreenCubit extends Cubit<MainScreenState> {
  List<Widget> screens = [
    const HomeScreen(),
    Container(),
    Container(),
  ];
  List<String> titles = ["Home", "Explore", "Help"];
  List<String> logos = [
    AppAssets.navHome,
    AppAssets.navSearch,
    AppAssets.navHelp,
  ];
  // Icon heights from Figma, in `.w` units.
  List<double> logoHeights = [4.3, 4.9, 4.4];

  int index = 0;
  MainScreenCubit() : super(MainScreenInitState());

  static MainScreenCubit get(BuildContext context) =>
      context.read<MainScreenCubit>();

  void changeMainScreen(int index) {
    emit(ChangeScreenLoading());
    this.index = index;
    emit(ChangeScreenLoaded());
  }
}
