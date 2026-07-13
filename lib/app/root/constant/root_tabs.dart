import 'package:mentra/features/home/presentation/views/home_view.dart';
import 'package:mentra/features/insights/presentation/views/insight_view.dart';
import 'package:mentra/features/profile/presentation/views/profile_view.dart';
import 'package:mentra/features/to_do/presentation/views/to_do_view.dart';
import 'package:mentra/app/root/model/root_tab_item.dart';



const rootTabs = [
  RootTabItem(
    label: 'Home',
    iconPath: 'assets/icons/home.svg',
    activeIconPath: 'assets/icons/home_enabeled.svg',
    page: HomeView(),
  ),

  RootTabItem(
    label: 'To Do',
    iconPath: 'assets/icons/todo.svg',
    activeIconPath: 'assets/icons/todo_enabeled.svg',
    page: ToDoView(),
  ),

  RootTabItem(
    label: 'Insights',
    iconPath: 'assets/icons/insights.svg',
    activeIconPath: 'assets/icons/insights_enabeled.svg',
    page: InsightView()
  ),

  RootTabItem(
    label: 'Profile',
    iconPath: 'assets/icons/profile.svg',
    activeIconPath: 'assets/icons/profile_enabled.svg',
    page: ProfileView(),
  ),
];
