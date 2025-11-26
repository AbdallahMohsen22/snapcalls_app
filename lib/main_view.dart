import 'package:flutter/material.dart';
import 'package:snapcalls_app/gen/assets.gen.dart';


class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {

  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Image.asset(AppImages.images.splash.path, fit: BoxFit.contain)));
  }
}
