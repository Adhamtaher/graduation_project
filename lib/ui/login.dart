import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/login/bloc.dart';
import 'package:graduation_project/logic/login/event.dart';
import 'package:graduation_project/logic/login/state.dart';
import 'package:graduation_project/logic/recommended_doctors/bloc.dart';
import 'package:graduation_project/logic/recommended_doctors/event.dart';
import 'package:graduation_project/logic/sign_up/bloc.dart';
import 'package:graduation_project/logic/speciality/bloc.dart';
import 'package:graduation_project/logic/speciality/event.dart';
import 'package:graduation_project/ui/home_page.dart';
import 'package:graduation_project/ui/sign_up.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/color_manager.dart';
import '../logic/home/bloc.dart';
import '../logic/home/event.dart';
import '../model/register_model.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool _obscurePassword = true;
  bool isChecked = false;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void _submitLogin(BuildContext context) {
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please fill all fields',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    final model = RegisterModel(
      name: 'User',
      email: emailController.text.trim(),
      phone: '',
      gender: 0,
      password: passwordController.text,
      passwordConfirmation: '',
    );

    context.read<LoginBloc>().add(LoginSubmitted(model));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.only(right: 30, left: 30, top: 88, bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome Back',
              style: TextStyle(
                color: ColorManager.primaryColor,
                fontWeight: FontWeight.w700,
                fontSize: 24,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "We're excited to have you back, can't wait to see what you've been up to since you last logged in.",
              style: TextStyle(
                color: ColorManager.secondaryColor,
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
            SizedBox(height: 36),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                labelStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: Color.fromRGBO(237, 237, 237, 1),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                ),
                labelText: 'Password',
                labelStyle: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                contentPadding: EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: Color.fromRGBO(237, 237, 237, 1),
                  ),
                ),
              ),
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  activeColor: Colors.blue,
                  checkColor: Colors.white,
                  side: BorderSide(color: ColorManager.secondaryColor),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  onChanged: (value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
                Text(
                  'Remember me',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                ),
                Spacer(),
                Text(
                  'Forget password?',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: ColorManager.primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 32),
            BlocConsumer<LoginBloc, LoginStates>(
              listener: (context, state) async {
                if (state is LoginLoaded) {
                  final prefs = await SharedPreferences.getInstance();

                  await prefs.setBool('isLoggedIn', isChecked);
                  await prefs.setString('token', state.token);
                  await prefs.setString('username', state.username);
                  await prefs.setString('email', emailController.text.trim());
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Logged in successfully',
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: Colors.green,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      duration: Duration(seconds: 3),
                    ),
                  );

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MultiBlocProvider(
                        providers: [
                          BlocProvider(
                            create: (_) =>
                                HomeBloc(Dio(), state.token)
                                  ..add(FetchDoctors()),
                          ),
                          BlocProvider(
                            create: (_) =>
                                SpecialityBloc(Dio(), state.token)
                                  ..add(GetSpecialities()),
                          ),
                          BlocProvider(
                            create: (_) =>
                                DoctorsBloc(Dio(), state.token)
                                  ..add(GetDoctors()),
                          ),
                        ],
                        child: HomePage(username: state.username),
                      ),
                    ),
                  );
                }
                if (state is LoginError) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.message)));
                }
              },
              builder: (context, state) {
                return SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: state is LoginLoading
                        ? null
                        : () => _submitLogin(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: ColorManager.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: state is LoginLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          )
                        : const Text(
                            'Login',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                  ),
                );
              },
            ),
            SizedBox(height: 48),
            Row(
              children: [
                Expanded(
                  child: Divider(color: Color.fromRGBO(224, 224, 224, 1)),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'Or sign up with',
                    style: TextStyle(
                      color: ColorManager.secondaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(color: Color.fromRGBO(224, 224, 224, 1)),
                ),
              ],
            ),
            SizedBox(height: 32),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset('assets/google.png', height: 32),
                  SizedBox(width: 32),
                  Image.asset('assets/facebook.png', height: 32),
                  SizedBox(width: 32),
                  Image.asset('assets/apple.png', height: 32),
                ],
              ),
            ),
            SizedBox(height: 32),
            Center(
              child: Text.rich(
                textAlign: TextAlign.center,
                TextSpan(
                  text: 'By logging, you agree to our ',
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: ColorManager.secondaryColor,
                  ),
                  children: [
                    TextSpan(
                      text: 'Terms & Conditions ',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Color.fromRGBO(36, 36, 36, 1),
                      ),
                    ),
                    TextSpan(
                      text: 'and ',
                      style: TextStyle(
                        fontWeight: FontWeight.w400,
                        fontSize: 12,
                        color: ColorManager.secondaryColor,
                      ),
                    ),
                    TextSpan(
                      text: 'PrivacyPolicy.',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 12,
                        color: Color.fromRGBO(36, 36, 36, 1),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Don't have an account?",
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color.fromRGBO(36, 36, 36, 1),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider(
                            create: (context) => SignUpBloc(Dio()),
                            child: SignUp(),
                          ),
                        ),
                      );
                    },
                    child: Text(
                      'SignUp',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        color: ColorManager.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
