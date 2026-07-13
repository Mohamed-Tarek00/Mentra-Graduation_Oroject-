import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/router/app_router_names.dart';
import 'package:mentra/app/app_cubit/app_cubit.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logo1Opacity;
  late final Animation<double> _logo2Opacity;
  late final Animation<Color?> _backgroundColor;

  bool _animationFinished = false;
  bool _stateReady = false;
  bool _navigated = false;

  AppState? _appState;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _logo1Opacity = Tween<double>(begin: 1, end: 0).animate(_controller);
    _logo2Opacity = Tween<double>(begin: 0, end: 1).animate(_controller);

    _backgroundColor = ColorTween(
      begin: kPrimaryColor,
      end: Colors.white,
    ).animate(_controller);

    Future.delayed(const Duration(milliseconds: 500), () {
      _controller.forward();
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _animationFinished = true;
        _tryNavigate();
      }
    });
  }

  void _tryNavigate() {
    if (!_animationFinished || !_stateReady || _navigated) return;

    final state = _appState;
    if (state == null) return;

    _navigated = true;

    switch (state.status) {
      case AppStatus.authenticated:
        context.go(AppRouterNames.root);
        break;

      case AppStatus.unauthenticated:
      case AppStatus.error:
        context.go(AppRouterNames.onBoarding);
        break;

      case AppStatus.loading:
      case AppStatus.initial:
        break;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppCubit, AppState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        _stateReady = true;
        _appState = state;
        _tryNavigate();
      },
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, _) => Scaffold(
          backgroundColor: _backgroundColor.value,
          body: Center(
            child: Stack(
              alignment: Alignment.center,
              children: [
                FadeTransition(
                  opacity: _logo1Opacity,
                  child: SvgPicture.asset(
                    "assets/logos/logo1.svg",
                    width: 235.w,
                    height: 200.h,
                  ),
                ),
                FadeTransition(
                  opacity: _logo2Opacity,
                  child: SvgPicture.asset(
                    "assets/logos/logo2.svg",
                    width: 235.w,
                    height: 200.h,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
