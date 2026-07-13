import 'package:flutter/material.dart';
import 'package:mentra/app.dart';
import 'package:mentra/app/di.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupServiceLocator();

  runApp(const Mentra());
}
