import 'package:dio/dio.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/app/router/app_router.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/core/utils/app_preferences.dart';
import 'package:mentra/core/utils/log_out_stream.dart';
import 'package:mentra/app/di.dart';


class DioHelper {
  static const String baseUrl = 'http://mentraa.runasp.net/api/';
  DioHelper();
  Dio createDio() {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        validateStatus: (status) => status != null && status < 400,
        headers: {
          'Accept': 'application/json',
          'Accept-Language': 'ar',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
      ),
    );
    tokenInterceptor(dio);

    return dio;
  }

  void tokenInterceptor(Dio dio) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await getIt<AppPreferences>().getToken();
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (err, handler) async {
          if (err.response?.statusCode == 401 ||
              err.response?.statusCode == 403) {
            // Logout_Stream
            getIt<LogoutStream>().addEvent('logout');
            await getIt<AppPreferences>().clearAllData();

            final context = routerKey.currentContext;
            if (context != null && context.mounted) {
              context.go(AppRouterNames.loginView);
            }
          }
          handler.next(err);
        },
      ),
    );
  }
}
