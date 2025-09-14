import 'package:flutter/material.dart';
import 'package:messaging_app/pages/intro_page.dart';
import 'package:messaging_app/pages/register_page.dart';

class LoginOrRegister extends StatefulWidget {
  const LoginOrRegister({super.key});

  @override
  State<LoginOrRegister> createState() => _LoginOrRegisterState();
}


class _LoginOrRegisterState extends State<LoginOrRegister> {
  bool isLogin = true; // Default to login mode

  void togglePages() {
  setState(() {
    isLogin = !isLogin;
  });
}
  @override
  Widget build(BuildContext context) {
    if (isLogin) {
      return IntroPage(onTap: togglePages);
    } else {
      return RegisterPage(onTap: togglePages);
    }
  }
}
