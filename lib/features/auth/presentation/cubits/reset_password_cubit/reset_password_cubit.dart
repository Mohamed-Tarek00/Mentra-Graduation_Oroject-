import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/features/auth/domain/entities/reset_password_response_entity.dart';
import 'package:mentra/features/auth/domain/entities/reset_password_request_entity.dart';
import 'package:mentra/features/auth/domain/usecases/reset_password_usecase.dart';
part 'reset_password_state.dart';

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit(this.resetPasswordUsecase) : super(ResetPasswordInitial());
  final ResetPasswordUsecase resetPasswordUsecase;

  Future<void> resetPassword(ResetPasswordRequestEntity request) async {
    emit(ResetPasswordLoading());
    final result = await resetPasswordUsecase.call(request);
    result.fold(
      (failure) => emit(ResetPasswordFailure(message: failure.errorMessage)),
      (response) => emit(ResetPasswordSuccess(response: response)),
    );
  }
}
