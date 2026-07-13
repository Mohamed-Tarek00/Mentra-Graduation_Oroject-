import 'package:mentra/features/profile/domain/entities/user_entity.dart';
import 'package:mentra/features/user_settings/domain/entities/user_settings_entity.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  final SharedPreferences _preferences;

  AppPreferences(this._preferences);

  Future<void> saveToken({required String token}) async {
    await _preferences.setString('token', token);
  }

  Future<String?> getToken() async {
    return _preferences.getString('token');
  }

  Future<void> saveUserSettings( UserSettingsEntity userSettings) async {
    await _preferences.setInt('totalScore', userSettings.totalScore);
    await _preferences.setString('adhdLevel', userSettings.level);
    await _preferences.setString(
      'recommendationMessage',
      userSettings.recommendationMessage,
    );
    await _preferences.setInt('studyTime', userSettings.studyTime);
    await _preferences.setInt('breakTime', userSettings.breakTime);
  }

  Future<UserSettingsEntity?> getUserSettings() async {
    final totalScore = _preferences.getInt('totalScore');
    final level = _preferences.getString('adhdLevel');
    final recommendationMessage = _preferences.getString(
      'recommendationMessage',
    );
    final studyTime = _preferences.getInt('studyTime');
    final breakTime = _preferences.getInt('breakTime');

    if (totalScore == null ||
        level == null ||
        recommendationMessage == null ||
        studyTime == null ||
        breakTime == null) {
      return null;
    }

    return UserSettingsEntity(
      totalScore: totalScore,
      level: level,
      recommendationMessage: recommendationMessage,

      studyTime: studyTime,
      breakTime: breakTime,
    );
  }

  Future<void> saveUserProfile(UserEntity user) async {
    await _preferences.setString('displayName', user.displayName);
    await _preferences.setString('email', user.email);
    await _preferences.setString('userName', user.userName);
    await _preferences.setInt('age', user.age);
    await _preferences.setString(
      'profilePicturePath',
      user.profilePicturePath ?? '',
    );
  }

  Future<UserEntity?> getUserProfile() async {
    final displayName = _preferences.getString('displayName');
    final email = _preferences.getString('email');
    final userName = _preferences.getString('userName');
    final age = _preferences.getInt('age');
    final profilePicturePath = _preferences.getString('profilePicturePath');

    if (displayName == null ||
        email == null ||
        userName == null ||
        age == null) {
      return null;
    }

    return UserEntity(
      displayName: displayName,
      email: email,
      userName: userName,
      age: age,
      profilePicturePath: profilePicturePath,
    );
  }

  Future<void> clearAllData() async {
    await _preferences.clear();
  }
}
