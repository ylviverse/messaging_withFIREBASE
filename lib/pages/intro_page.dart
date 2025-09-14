import 'package:flutter/material.dart';
import 'package:messaging_app/components/buttons.dart';
import 'package:messaging_app/components/text_field.dart';
import 'package:messaging_app/themes/colors.dart';


class IntroPage extends StatefulWidget {
  final void Function()? onTap;
  const IntroPage({super.key,
  required this.onTap,
  });


  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {

    //controller
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: MyColor.soft,
        ),

        child: Center(
          child: 
              Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.message,
                color: MyColor.primary,
                size: 90,
              ),

              const SizedBox(height: 20),

              Text('Talk to your friends!',
                  style: TextStyle(
                    color: MyColor.khaki,
                    fontSize: 20,
                  )),

              const SizedBox(height: 20),

              MyTextField(
                hintText: 'Email',
                obscureText: false,
                controller: _emailController,
              ),

              MyTextField(
                hintText: 'Password',
                obscureText: true,
                controller: _passwordController,
              ),

              MyButton(text: 'Login'),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Dont have an acoount yet?'),
                TextButton(
            onPressed: widget.onTap,  
            child: Text(
              'Sign Up',
              style: TextStyle(
                color: MyColor.primary,
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
                ],
              ),
            

            ],

            
              )
        ),
      ),
    );
  }
}