import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mentra/core/constant.dart';
import 'package:mentra/app/root/constant/root_tabs.dart';
import 'package:mentra/app/root/cubit/root_cubit.dart';
import 'package:mentra/app/root/widgets/root_bottom_nav_bar.dart';
import 'package:mentra/core/utils/keep_alive_warper.dart';

class RootBody extends StatefulWidget {
  const RootBody({super.key});

  @override
  State<RootBody> createState() => _RootBodyState();
}

class _RootBodyState extends State<RootBody> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController();

  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    context.read<RootCubit>().changeTab(index);
  }

  void _onTap(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );

    context.read<RootCubit>().changeTab(index);
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RootCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          backgroundColor: kScaffoldColor,

          body: PageView(
            controller: _controller,
            onPageChanged: _onPageChanged,
            children: rootTabs
                .map((e) => KeepAliveWrapper(child: e.page))
                .toList(),
          ),

          bottomNavigationBar: RootBottomNavBar(
            currentIndex: currentIndex,
            onTap: _onTap,
          ),
        );
      },
    );
  }
}
