import 'package:flutter/material.dart';
import 'package:messaging_app/components/buttons.dart';
import 'package:messaging_app/components/text_field.dart';
import 'package:messaging_app/themes/colors.dart';


class RegisterPage extends StatefulWidget {
  final void Function()? onTap;
  const RegisterPage({super.key,
  required this.onTap,
  });


  @override
  State<RegisterPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<RegisterPage> {

    //controller
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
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

              Text('lets create an acount for you!',
                  style: TextStyle(
                    color: MyColor.khaki,
                    fontSize: 20,
                  )),

              const SizedBox(height: 20),

              MyTextField(
                hintText: 'Name',
                obscureText: false,
                controller: _nameController,
              ),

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

              MyTextField(
                hintText: 'Confirm Password',
                obscureText: true,
                controller: _confirmPasswordController
              ),

              MyButton(text: 'Register'),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Already have an account?',),
                TextButton(
            onPressed: widget.onTap,  
            child: Text(
              'Sign In',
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