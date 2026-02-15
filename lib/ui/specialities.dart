import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/ui/recommended_doctors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/color_manager.dart';
import '../core/speciality_assets.dart';
import '../logic/recommended_doctors/bloc.dart';
import '../logic/recommended_doctors/event.dart';
import '../logic/speciality/bloc.dart';
import '../logic/speciality/state.dart';

class Specialities extends StatefulWidget {
  const Specialities({super.key});

  @override
  State<Specialities> createState() => _SpecialitiesState();
}

class _SpecialitiesState extends State<Specialities> {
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
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
            size: 24,
          ),
        ),
        centerTitle: true,
        title: Text(
          'Specialities',
          style: TextStyle(
            color: ColorManager.textColor,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(
              Icons.more_horiz_outlined,
              color: Colors.black,
              size: 24,
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: BlocBuilder<SpecialityBloc, SpecialityState>(
          builder: (context, state) {
            if (state is SpecialityLoading) {
              return Center(child: CircularProgressIndicator());
            }

            if (state is SpecialityLoaded) {
              return GridView.builder(
                itemCount: state.list.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 24,
                  crossAxisSpacing: 24,
                    childAspectRatio: 0.8
                ),
                itemBuilder: (context, index) {
                  final speciality = state.list[index];
                  final iconPath = specialityIcons[speciality.id];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BlocProvider(
                            create: (_) => DoctorsBloc(Dio(), token)
                              ..add(FilterDoctors(speciality.id)),
                            child: RecommendedDoctors(),
                          ),
                        ),
                      );
                    },

                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Color(0xFFF4F8FF),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: iconPath != null
                                ? Image.asset(iconPath, width: 38, height: 38)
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
                            fontWeight: FontWeight.w400,
                            color: ColorManager.textColor,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }

            if (state is SpecialityError) {
              return Text('Failed to load specialties');
            }

            return SizedBox();
          },
        ),
      ),
    );
  }
}
