abstract class MoreScreenState {}

class MoreScreenStateInitState extends MoreScreenState {}


class PaginationLoading extends MoreScreenState {}

class UpdateProfileLoading extends MoreScreenState {}

class UpdateProfileLoaded extends MoreScreenState {}

class UpdateProfileError extends MoreScreenState {
  final String error;
  UpdateProfileError({required this.error});
}

class DeleteAccountLoading extends MoreScreenState {}

class DeleteAccountLoaded extends MoreScreenState {
  final String message;
  DeleteAccountLoaded({required this.message});
}

class DeleteAccountError extends MoreScreenState {
  final String error;
  DeleteAccountError({required this.error});
}

