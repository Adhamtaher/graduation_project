import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/book_appointment/bloc.dart';
import 'package:graduation_project/logic/doctor_details/bloc.dart';
import 'package:graduation_project/logic/doctor_details/event.dart';
import 'package:graduation_project/logic/doctor_details/state.dart';
import 'package:graduation_project/model/doctor.dart';
import 'package:graduation_project/ui/book_appointment.dart';
import 'package:graduation_project/ui/widget/about.dart';
import 'package:graduation_project/ui/widget/location.dart';
import 'package:graduation_project/ui/widget/review.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/color_manager.dart';

class DoctorDetails extends StatefulWidget {
  final int doctorId;

  const DoctorDetails({super.key, required this.doctorId});

  @override
  State<DoctorDetails> createState() => _DoctorDetailsState();
}

class _DoctorDetailsState extends State<DoctorDetails> {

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
    context.read<DoctorDetailsBloc>().add(GetDoctorDetails(widget.doctorId));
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
          'Doctor details',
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
        padding: EdgeInsets.only(left: 24, right: 24, top: 32),
        child: Column(
          children: [
            BlocBuilder<DoctorDetailsBloc, DoctorDetailsStates>(
              builder: (context, state) {
                if (state is DoctorDetailsLoading) {
                  return Center(child: CircularProgressIndicator());
                }
                if (state is DoctorDetailsLoaded) {
                  return Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              state.doctor.photo,
                              width: 84,
                              height: 84,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 84,
                                height: 84,
                                color: Colors.grey.shade200,
                                child: Icon(Icons.person, size: 30),
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          state.doctor.name,
                                          style: TextStyle(
                                            color: ColorManager.textColor,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          '${state.doctor.specialization} | ${state.doctor.city}',
                                          style: TextStyle(
                                            color: ColorManager.secondaryColor,
                                            fontSize: 12,
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          state.doctor.degree,
                                          style: TextStyle(
                                            color: ColorManager.primaryColor,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Spacer(),
                                    //SizedBox(width: 8),
                                    Image.asset(
                                      'assets/message_icon2.png',
                                      scale: 24,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.star_rounded,
                                      color: Colors.amber,
                                      size: 16,
                                    ),
                                    Text(
                                      '4.8 ',
                                      style: TextStyle(
                                        color: ColorManager.secondaryColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    Text(
                                      '(4,279 reviews)',
                                      style: TextStyle(
                                        color: ColorManager.secondaryColor,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      DefaultTabController(
                        length: 3,
                        child: Column(
                          children: [
                            TabBar(
                              tabs: [
                                Tab(text: 'About'),
                                Tab(text: 'Location'),
                                Tab(text: 'Reviews'),
                              ],
                            ),
                            SizedBox(
                              height: 425,
                              child: TabBarView(
                                children: [
                                  About(doctor: state.doctor),
                                  Location(
                                    address: state.doctor.address,
                                    doctor: state.doctor,
                                  ),
                                  Review(),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => BlocProvider(
                                  create: (_) => AppointmentBloc(Dio(), token),
                                  child: BookAppointment(doctor: state.doctor,),
                                ),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ColorManager.primaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            'Make an appointment',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }
                if (state is DoctorDetailsError) {
                  return Center(child: Text(state.message));
                }
                return SizedBox();
              },
            ),

          ],
        ),
      ),
    );
  }
}
