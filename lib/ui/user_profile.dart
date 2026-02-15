import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/core/color_manager.dart';
import 'package:graduation_project/logic/home/bloc.dart';
import 'package:graduation_project/logic/user_profile/bloc.dart';
import 'package:graduation_project/logic/user_profile/event.dart';
import 'package:graduation_project/logic/user_profile/state.dart';
import 'package:graduation_project/ui/home_page.dart';
import 'package:graduation_project/ui/recommended_doctors.dart';
import 'package:graduation_project/ui/settings.dart';
import 'package:graduation_project/ui/user_update.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../logic/home/event.dart';
import '../logic/logout/bloc.dart';
import '../logic/recommended_doctors/bloc.dart';
import '../logic/recommended_doctors/event.dart';
import '../logic/speciality/bloc.dart';
import '../logic/speciality/event.dart';
import '../logic/user_update/bloc.dart';
import '../logic/user_update/event.dart';

class UserProfile extends StatefulWidget {
  const UserProfile({super.key});

  @override
  State<UserProfile> createState() => _UserProfileState();
}

class _UserProfileState extends State<UserProfile> {
  int selectedIndex = 0;
  String token = '';
  String username = '';
  File? profilePic;

  @override
  void initState() {
    super.initState();
    _loadPic();
    _loadToken().then((t) {
      token = t;
      context.read<ProfileBloc>().add(FetchProfile());
    });
  }

  Future<String> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token') ?? '';
  }

  Future<File?> _getSavedPic() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/profile_avatar.png');
    if (file.existsSync()) {
      return file;
    }
    return null;
  }

  Future<void> _loadPic() async {
    final file = await _getSavedPic();
    if (file != null) {
      setState(() {
        profilePic = file;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primaryColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.white,
            size: 24,
          ),
        ),
        centerTitle: true,
        title: Text(
          'Profile',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => Settings(),
                ),
              );

            },
            icon: Icon(Icons.settings, color: Colors.white, size: 24),
          ),
          SizedBox(width: 16),
        ],
        backgroundColor: ColorManager.primaryColor,
      ),
      body: BlocBuilder<ProfileBloc, ProfileStates>(
        builder: (context, state) {
          if (state is ProfileLoading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is ProfileLoaded) {
            username = state.user.name;
            return Padding(
              padding: EdgeInsets.only(top: 92),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(32),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(top: 80, right: 24, left: 24),
                      child: Column(
                        children: [
                          SizedBox(height: 32),
                          Text(
                            state.user.name,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                              color: ColorManager.textColor,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            state.user.email,
                            style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                              color: ColorManager.secondaryColor,
                            ),
                          ),
                          SizedBox(height: 24),
                          Container(
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Color.fromRGBO(248, 248, 248, 1),
                            ),
                            child: Row(
                              children: [
                                Spacer(),
                                Text(
                                  'My appointments',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: ColorManager.textColor,
                                  ),
                                ),
                                Spacer(),
                                Container(
                                  width: 1,
                                  height: 42,
                                  color: Color.fromRGBO(224, 224, 224, 1),
                                ),
                                Spacer(),
                                Text(
                                  'Medical records',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                    color: ColorManager.textColor,
                                  ),
                                ),
                                Spacer(),
                              ],
                            ),
                          ),
                          SizedBox(height: 24),
                          GestureDetector(
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BlocProvider(
                                    create: (_) =>
                                        UserUpdateBloc(Dio(), token)
                                          ..add(FetchUserProfile()),
                                    child: UserUpdate(),
                                  ),
                                ),
                              );
                              await _loadPic();
                              context.read<ProfileBloc>().add(FetchProfile());
                            },
                            child: Row(
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Color.fromRGBO(234, 242, 255, 1),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Image.asset(
                                    'assets/personalcard.png',
                                    scale: 24,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Text(
                                  'Personal information',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                    color: ColorManager.textColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            height: 24,
                            color: Color.fromRGBO(237, 237, 237, 1),
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Color.fromRGBO(233, 250, 239, 1),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Image.asset(
                                  'assets/test.png',
                                  scale: 24,
                                ),
                              ),
                              SizedBox(width: 12),
                              Text(
                                'My tests & diagnostic',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: ColorManager.textColor,
                                ),
                              ),
                            ],
                          ),
                          Divider(
                            height: 24,
                            color: Color.fromRGBO(237, 237, 237, 1),
                          ),
                          SizedBox(height: 12),
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: Color.fromRGBO(255, 238, 239, 1),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Image.asset(
                                  'assets/wallet.png',
                                  scale: 24,
                                ),
                              ),
                              SizedBox(width: 12),
                              Text(
                                'Payment',
                                style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: ColorManager.textColor,
                                ),
                              ),
                            ],
                          ),
                          Divider(
                            height: 24,
                            color: Color.fromRGBO(237, 237, 237, 1),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: -40,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(shape: BoxShape.circle),
                        child: CircleAvatar(
                          radius: 60,
                          backgroundImage: profilePic != null
                              ? FileImage(profilePic!)
                              : const AssetImage('assets/avatar.png')
                                    as ImageProvider,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          if (state is ProfileError) {
            return Text(state.message);
          }
          return SizedBox();
        },
      ),

      floatingActionButton: SizedBox(
        width: 72,
        height: 72,
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (_) =>
                  DoctorsBloc(Dio(), token)..add(GetDoctors()),
                  child: RecommendedDoctors(),
                ),
              ),
            );
          },
          backgroundColor: ColorManager.primaryColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 4),
              borderRadius: BorderRadius.circular(28),
            ),
            alignment: Alignment.center,
            child: Image.asset('assets/search_icon.png', width: 24, height: 24),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        notchMargin: 8,
        color: Colors.white,
        elevation: 8,
        child: SizedBox(
          height: 80,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                onPressed: () {
                  setState(() => selectedIndex = 0);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MultiBlocProvider(
                        providers: [
                          BlocProvider(
                            create: (_) =>
                                HomeBloc(Dio(), token)..add(FetchDoctors()),
                          ),
                          BlocProvider(
                            create: (_) =>
                                SpecialityBloc(Dio(), token)
                                  ..add(GetSpecialities()),
                          ),
                        ],
                        child: HomePage(username: username),
                      ),
                    ),
                  );
                },
                icon: Image.asset(
                  'assets/home_icon.png',
                  width: 26,
                  height: 26,
                ),
              ),

              Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() => selectedIndex = 1);
                    },
                    icon: Image.asset(
                      'assets/message_icon.png',
                      width: 26,
                      height: 26,
                    ),
                  ),
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(width: 48),

              IconButton(
                onPressed: () {
                  setState(() => selectedIndex = 2);
                },
                icon: Image.asset(
                  'assets/calendar_icon.png',
                  width: 26,
                  height: 26,
                ),
              ),

              IconButton(
                onPressed: () {
                  setState(() => selectedIndex = 3);
                },
                icon: Image.asset(
                  'assets/profile_filled.png',
                  width: 26,
                  height: 26,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
