import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/features/auth/domain/entities/auth_response_entity.dart';
import 'package:mentra/features/auth/domain/entities/register_request_entity.dart';
import 'package:mentra/features/auth/domain/usecases/register_usecase.dart';

part 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  RegisterCubit(this.registerUsecase) : super(RegisterInitial());
  final RegisterUsecase registerUsecase;

  Future<void> register(RegisterRequestEntity request) async {
    emit(RegisterLoading());
    final result = await registerUsecase.call(request);
    result.fold(
      (failure) => emit(RegisterFailure(message: failure.errorMessage)),
      (response) => emit(RegisterSuccess(response: response)),
    );
  }
}
