import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/app_assets.dart';
import 'package:injectable/injectable.dart';

import '../../home/view/screens/home_screen.dart';
import '../../more/view/screens/more_screen.dart';

import 'main_screen_state.dart';

@injectable
class MainScreenCubit extends Cubit<MainScreenState> {
  List<Widget> screens = [
    const HomeScreen(),
     Container(),
     Container(),
    const MoreScreen(),
  ];
  List<String> titles = ["Home", "Offers", "Packages", "More"];
  List<String> logos = [
    AppAssets.home,
    AppAssets.offer,
    AppAssets.packag,
    AppAssets.more,
  ];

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
