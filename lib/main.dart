import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/login/bloc.dart';
import 'package:graduation_project/logic/logout/bloc.dart';
import 'package:graduation_project/ui/home_page.dart';
import 'package:graduation_project/ui/splash_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'logic/home/bloc.dart';
import 'logic/home/event.dart';
import 'logic/recommended_doctors/bloc.dart';
import 'logic/recommended_doctors/event.dart';
import 'logic/speciality/bloc.dart';
import 'logic/speciality/event.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  final String username = prefs.getString('username') ?? '';
  final String token = prefs.getString('token') ?? '';

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LogoutBloc(Dio())),
        BlocProvider(create: (_) => LoginBloc(Dio())),
      ],
      child: MyApp(isLoggedIn: isLoggedIn, username: username, token: token,),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  final String username;
  final String token;

  const MyApp({super.key, required this.isLoggedIn, required this.username, required this.token});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DocDoc',
      theme: ThemeData(
        fontFamily: 'Inter',
        scaffoldBackgroundColor: Colors.white,
      ),
      home: isLoggedIn
          ? MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (_) => HomeBloc(Dio(), token)..add(FetchDoctors()),
                ),
                BlocProvider(
                  create: (_) =>
                      SpecialityBloc(Dio(), token)..add(GetSpecialities()),
                ),
                BlocProvider(
                  create: (_) => DoctorsBloc(Dio(), token)..add(GetDoctors()),
                ),
              ],
              child: HomePage(username: username),
            )
          : SplashScreen(),
    );
  }
}
