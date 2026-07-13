import 'dart:io';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mentra/features/home/domain/entities/upload_file_response_entity.dart';
import 'package:mentra/features/home/domain/usecases/upload_file_usecase.dart';
part 'upload_file_state.dart';

class UploadFileCubit extends Cubit<UploadFileState> {
  UploadFileCubit(this._uploadFileUsecase) : super(UploadFileInitial());

  final UploadFileUsecase _uploadFileUsecase;

  File? selectedFile;

  Future<void> pickAndUploadFile(File file) async {
    selectedFile = file;

    emit(UploadFileLoading());

    final result = await _uploadFileUsecase(file);

    if (isClosed) return;

    result.fold(
      (failure) {
        if (!isClosed) {
          emit(UploadFileFailure(message: failure.errorMessage));
        }
      },
      (response) {
        if (!isClosed) {
          emit(UploadFileSuccess(response: response));
        }
      },
    );
  }

  void resetUpload() {
    if (isClosed) return;

    selectedFile = null;
    emit(UploadFileInitial());
  }

  @override
  Future<void> close() {
    print('UPLOAD CUBIT CLOSED');
    return super.close();
  }
}
