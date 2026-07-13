import 'package:mentra/core/utils/api_service.dart';
import 'package:mentra/features/user_settings/data/models/user_settings_model.dart';

abstract class UserSettingsDataSource {
  Future<UserSettingsModel> getUserSettings();
}

class UserSettingsDataSourceImpl implements UserSettingsDataSource {
  final ApiService _apiService;

  UserSettingsDataSourceImpl(this._apiService);

  @override
  Future<UserSettingsModel> getUserSettings() async {
    final response = await _apiService.get(endPoint: 'Quiz/my-level');

    return UserSettingsModel.fromJson(response.data);
  }
}
