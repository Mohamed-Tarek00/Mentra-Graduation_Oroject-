import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';
import 'package:mentra/core/utils/app_preferences.dart';
import 'package:mentra/features/profile/domain/entities/user_entity.dart';
import 'package:mentra/features/profile/domain/usecases/profile_usecase.dart';
import 'package:mentra/features/profile/domain/usecases/upload_profile_photo_use_case.dart';

part 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileUsecase profileUsecase;
  final UploadProfilePhotoUseCase uploadProfilePhotoUseCase;
  final AppPreferences appPreferences;
  final AppCubit appCubit; 


  ProfileCubit(
    this.profileUsecase,
    this.uploadProfilePhotoUseCase,
    this.appPreferences, this.appCubit,
  ) : super(ProfileInitial());

  Future<void> getProfile() async {
    emit(ProfileLoading());

    final result = await profileUsecase.call();

    result.fold(
      (failure) => emit(ProfileFailure(message: failure.errorMessage)),
      (response) async {
        await appPreferences.saveUserProfile(response);
        await appCubit.updateUserProfile(response);
        emit(ProfileLoaded(response: response));
      },
    );
  }


Future<void> uploadProfilePhoto(File image) async {
    final currentUser = state is ProfileLoaded
        ? (state as ProfileLoaded).response
        : appCubit.state.user;
    if (currentUser == null) return;
    emit(ProfileUploading());
    final result = await uploadProfilePhotoUseCase.call(image);
    result.fold(
      (failure) {
        emit(ProfileFailure(message: failure.errorMessage));
      },
      (path) async {
        final updatedUser = currentUser.copyWith(profilePicture: path);
        await appCubit.updateUserProfile(updatedUser); 
        emit(ProfileLoaded(response: updatedUser));    
      },
    );
  }
}



