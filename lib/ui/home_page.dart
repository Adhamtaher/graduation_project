import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/core/color_manager.dart';
import 'package:graduation_project/logic/home/bloc.dart';
import 'package:graduation_project/logic/home/state.dart';
import 'package:graduation_project/logic/recommended_doctors/bloc.dart';
import 'package:graduation_project/logic/recommended_doctors/event.dart';
import 'package:graduation_project/logic/speciality/event.dart';
import 'package:graduation_project/logic/user_profile/bloc.dart';
import 'package:graduation_project/logic/user_profile/event.dart';
import 'package:graduation_project/ui/recommended_doctors.dart';
import 'package:graduation_project/ui/specialities.dart';
import 'package:graduation_project/ui/user_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/speciality_assets.dart';
import '../logic/doctor_details/bloc.dart';
import '../logic/speciality/bloc.dart';
import '../logic/speciality/state.dart';
import 'doctor_details.dart';

class HomePage extends StatefulWidget {
  final String username;

  HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  String token = '';

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      token = prefs.getString('token') ?? '';
    });
  }

  @override
  void initState() {
    super.initState();
    _loadToken();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.only(right: 30, left: 30, top: 48),
        child: Column(
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, ${widget.username}',
                      style: TextStyle(
                        color: ColorManager.textColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'How are you today?',
                      style: TextStyle(
                        color: ColorManager.secondaryColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Color.fromRGBO(245, 245, 245, 1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.notifications_outlined),
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
              height: 197,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Positioned(
                    top: 30,
                    left: 0,
                    right: 0,
                    child: Container(
                      width: double.infinity,
                      height: 167,
                      decoration: BoxDecoration(
                        color: ColorManager.primaryColor,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(top: 20, left: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Book and \nschedule with \nnearest doctor',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 16),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                backgroundColor: Colors.white,
                                padding: EdgeInsets.all(12),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                              ),
                              child: Text(
                                'Find nearby',
                                style: TextStyle(
                                  color: ColorManager.primaryColor,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 160,
                    child: Stack(
                      children: [
                        Image.asset('assets/home.png', height: 197, width: 136),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
            Row(
              children: [
                Text(
                  'Doctor Specialty',
                  style: TextStyle(
                    color: ColorManager.textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BlocProvider(
                          create: (_) =>
                          SpecialityBloc(Dio(), token)..add(GetSpecialities()),
                          child: Specialities(),
                        ),
                      ),
                    );
                  },
                  child: Text(
                    'See all',
                    style: TextStyle(
                      color: ColorManager.primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            BlocBuilder<SpecialityBloc, SpecialityState>(
              builder: (context, state) {
                if (state is SpecialityLoading) {
                  return Center(child: CircularProgressIndicator());
                }

                if (state is SpecialityLoaded) {
                  return SizedBox(
                    height: 100,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.list.length,
                      separatorBuilder: (_, __) => SizedBox(width: 16),
                      itemBuilder: (context, index) {
                        final speciality = state.list[index];
                        final iconPath = specialityIcons[speciality.id];
                        return GestureDetector(
                          onTap: () {
                            context.read<DoctorsBloc>().add(
                              FilterDoctors(speciality.id),
                            );
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider.value(
                                  value: context.read<DoctorsBloc>(),
                                  child: RecommendedDoctors(),
                                ),
                              ),
                            );
                          },
                          child: Column(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                decoration: BoxDecoration(
                                  color: Color(0xFFF4F8FF),
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: iconPath != null
                                      ? Image.asset(
                                          iconPath,
                                          width: 28,
                                          height: 28,
                                        )
                                      : Icon(
                                          Icons.local_hospital,
                                          color: ColorManager.primaryColor,
                                        ),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                speciality.name,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: ColorManager.textColor,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  );
                }

                if (state is SpecialityError) {
                  return Text('Failed to load specialties');
                }

                return SizedBox();
              },
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Text(
                  'Recommendation Doctor',
                  style: TextStyle(
                    color: ColorManager.textColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Spacer(),
                GestureDetector(
                  onTap: () {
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
                  child: Text(
                    'See all',
                    style: TextStyle(
                      color: ColorManager.primaryColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state is HomeLoading) {
                    return Center(child: CircularProgressIndicator());
                  }

                  if (state is HomeLoaded) {
                    return ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: state.doctors.length,
                      itemBuilder: (context, index) {
                        final doctor = state.doctors[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider(
                                  create: (_) => DoctorDetailsBloc(Dio(), token),
                                  child: DoctorDetails(doctorId: doctor.id),
                                ),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(12),
                                  child: Image.network(
                                    doctor.photo,
                                    width: 90,
                                    height: 90,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      width: 90,
                                      height: 90,
                                      color: Colors.grey.shade200,
                                      child: Icon(Icons.person, size: 40),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        doctor.name,
                                        style: TextStyle(
                                          color: ColorManager.textColor,
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      Text(
                                        '${doctor.specialization} | ${doctor.city}',
                                        style: TextStyle(
                                          color: ColorManager.secondaryColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        doctor.degree,
                                        style: TextStyle(
                                          color: ColorManager.primaryColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                      Text(
                                        '${doctor.phone} | ${doctor.price} EGP',
                                        style: TextStyle(
                                          color: ColorManager.primaryColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }

                  if (state is HomeError) {
                    return Center(child: Text(state.message));
                  }

                  return SizedBox();
                },
              ),
            ),
          ],
        ),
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
                },
                icon: Image.asset(
                  selectedIndex == 0
                      ? 'assets/home_icon_fill.png'
                      : 'assets/home_icon.png',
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
                      selectedIndex == 1
                          ? 'assets/message_icon_fill.png'
                          : 'assets/message_icon.png',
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
                  selectedIndex == 2
                      ? 'assets/calendar_icon_fill.png'
                      : 'assets/calendar_icon.png',
                  width: 26,
                  height: 26,
                ),
              ),

              IconButton(
                onPressed: () {
                  setState(() => selectedIndex = 3);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) =>
                            ProfileBloc(Dio(), token)..add(FetchProfile()),
                        child: UserProfile(),
                      ),
                    ),
                  );
                },
                icon: Image.asset(
                  'assets/profile.png',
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
