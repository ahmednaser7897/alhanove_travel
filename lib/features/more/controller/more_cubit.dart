import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:alhanove_travel/core/di/di.dart';
import 'package:alhanove_travel/data/storage/local/app_prefs.dart';
import 'package:alhanove_travel/features/auth/data/model/user_register_request.dart';
import 'package:injectable/injectable.dart';


import '../data/models/contact_us_model.dart';
import '../data/models/delete_account_request_model.dart';
import '../data/repository/more_repository.dart';
import 'more_state.dart';

@injectable
class MoreScreenCubit extends Cubit<MoreScreenState> {
  final MoreRepository _moreRepository;
  MoreScreenCubit(this._moreRepository) : super(MoreScreenStateInitState());
  static MoreScreenCubit get(BuildContext context) =>
      context.read<MoreScreenCubit>();

  ContactUsModel? contactUs;
  //int _currentPage = 1;
  //bool _hasNext = true;


  Future<void> updateProfile(UserRegisterRequestModel user) async {
    if (state is UpdateProfileLoading) return;

    emit(UpdateProfileLoading());

    final result = await _moreRepository.updateProfile(user);
    result.fold((l) => emit(UpdateProfileError(error: l.message)), (r) {
      getIt<AppPreferences>().userData(r.result);
      emit(UpdateProfileLoaded());
    });
  }

 
  Future<void> deleteAccount(DeleteAccountRequestModel body) async {
    if (state is DeleteAccountLoading) return;

    emit(DeleteAccountLoading());

    final result = await _moreRepository.deleteAccount(body);
    result.fold(
      (l) => emit(DeleteAccountError(error: l.message)),
      (r) async {
        await getIt<AppPreferences>().logOut();
        emit(
          DeleteAccountLoaded(
            message: r.message ?? "Account deleted successfully",
          ),
        );
      },
    );
  }
}
