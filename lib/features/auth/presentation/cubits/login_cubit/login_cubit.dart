import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/features/auth/domain/entities/auth_response_entity.dart';
import 'package:mentra/features/auth/domain/entities/login_request_entity.dart';
import 'package:mentra/features/auth/domain/usecases/login_usecase.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.loginUsecase) : super(LoginInitial());
  final LoginUsecase loginUsecase;

  Future<void> login(LoginRequestEntity request) async {
    emit(LoginLoading());
    final result = await loginUsecase.call(request);
    result.fold(
      (failure) => emit(LoginFailure(message: failure.errorMessage)),
      (response) => emit(LoginSuccess(response: response)),
    );
  }
}
