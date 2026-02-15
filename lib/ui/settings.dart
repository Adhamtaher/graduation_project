import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/core/color_manager.dart';
import 'package:graduation_project/logic/logout/bloc.dart';
import 'package:graduation_project/logic/logout/event.dart';
import 'package:graduation_project/logic/logout/state.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../logic/login/bloc.dart';
import 'login.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  void _confirmLogout(BuildContext context) {
    showCupertinoDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return CupertinoAlertDialog(
          title: Text(
            'Logout',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 16,
              color: ColorManager.textColor,
            ),
          ),
          content: Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text(
              "You’ll need to enter your username \nand password next time \nyou want to login",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: ColorManager.textColor,
              ),
            ),
          ),
          actions: [
            CupertinoDialogAction(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'Cancel',
                style: TextStyle(color: CupertinoColors.activeBlue),
              ),
            ),
            CupertinoDialogAction(
              isDestructiveAction: true,
              onPressed: () async {
                Navigator.pop(context);
                context.read<LogoutBloc>().add(LogoutSubmitted());
              },
              child: Text('Logout'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutBloc, LogoutStates>(
      listener: (context, state) {
        if (state is LogoutLoaded) {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  BlocProvider(create: (_) => LoginBloc(Dio()), child: Login()),
            ),
            (_) => false,
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: ColorManager.textColor,
              size: 24,
            ),
          ),
          centerTitle: true,
          title: Text(
            'Settings',
            style: TextStyle(
              color: ColorManager.textColor,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          backgroundColor: Colors.white,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 32, horizontal: 24),
          child: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.notifications_none_rounded,
                    color: ColorManager.textColor,
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Notification',
                    style: TextStyle(
                      color: ColorManager.textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: ColorManager.textColor,
                  ),
                ],
              ),
              Divider(height: 24, color: Color.fromRGBO(237, 237, 237, 1)),
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.live_help_outlined, color: ColorManager.textColor),
                  SizedBox(width: 12),
                  Text(
                    'FAQ',
                    style: TextStyle(
                      color: ColorManager.textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: ColorManager.textColor,
                  ),
                ],
              ),
              Divider(height: 24, color: Color.fromRGBO(237, 237, 237, 1)),
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.lock_outline_rounded,
                    color: ColorManager.textColor,
                  ),
                  SizedBox(width: 12),
                  Text(
                    'Security',
                    style: TextStyle(
                      color: ColorManager.textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: ColorManager.textColor,
                  ),
                ],
              ),
              Divider(height: 24, color: Color.fromRGBO(237, 237, 237, 1)),
              SizedBox(height: 12),
              Row(
                children: [
                  Icon(Icons.language_rounded, color: ColorManager.textColor),
                  SizedBox(width: 12),
                  Text(
                    'Language',
                    style: TextStyle(
                      color: ColorManager.textColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  Spacer(),
                  Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 18,
                    color: ColorManager.textColor,
                  ),
                ],
              ),
              Divider(height: 24, color: Color.fromRGBO(237, 237, 237, 1)),
              SizedBox(height: 12),
              GestureDetector(
                onTap: () => _confirmLogout(context),
                child: Row(
                  children: [
                    Icon(Icons.logout_rounded, color: Colors.red),
                    SizedBox(width: 12),
                    Text(
                      'Logout',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Spacer(),
                    Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 18,
                      color: Colors.red,
                    ),
                  ],
                ),
              ),
              Divider(height: 24, color: Color.fromRGBO(237, 237, 237, 1)),
            ],
          ),
        ),
      ),
    );
  }
}
