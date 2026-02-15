import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/logic/doctor_details/bloc.dart';
import 'package:graduation_project/logic/recommended_doctors/bloc.dart';
import 'package:graduation_project/logic/recommended_doctors/event.dart';
import 'package:graduation_project/logic/recommended_doctors/state.dart';
import 'package:graduation_project/ui/doctor_details.dart';
import 'package:graduation_project/widgets/filter_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/color_manager.dart';

class RecommendedDoctors extends StatefulWidget {
  const RecommendedDoctors({super.key});

  @override
  State<RecommendedDoctors> createState() => _RecommendedDoctorsState();
}

class _RecommendedDoctorsState extends State<RecommendedDoctors> {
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
          'Recommended doctors',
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
        padding: EdgeInsets.only(right: 30, left: 30, top: 18),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: SearchBar(
                    padding: MaterialStateProperty.all(
                      EdgeInsets.symmetric(horizontal: 16),
                    ),
                    backgroundColor: MaterialStateProperty.all(
                      Color.fromRGBO(245, 245, 245, 1),
                    ),
                    elevation: MaterialStateProperty.all(0),
                    hintText: 'Search for a doctor',
                    hintStyle: MaterialStateProperty.all(
                      TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color.fromRGBO(194, 194, 194, 1),
                      ),
                    ),
                    leading: Image.asset(
                      'assets/searchdark.png',
                      width: 18,
                      height: 18,
                    ),
                    onChanged: (value) {
                      if (value.isEmpty) {
                        context.read<DoctorsBloc>().add(GetDoctors());
                      } else {
                        context.read<DoctorsBloc>().add(SearchDoctors(value));
                      }
                    },
                  ),
                ),
                IconButton(
                  onPressed: () async {
                    FocusScope.of(context).unfocus();
                    final selectedId = await showModalBottomSheet<int>(
                      context: context,
                      isScrollControlled: true,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(28),
                        ),
                      ),
                      builder: (_) => FilterWidget(),
                    );

                    if (selectedId != null) {
                      if (selectedId == 0) {
                        context.read<DoctorsBloc>().add(GetDoctors());
                      } else {
                        context.read<DoctorsBloc>().add(
                          FilterDoctors(selectedId),
                        );
                      }
                    }
                  },
                  icon: Icon(Icons.filter_list),
                ),
              ],
            ),
            SizedBox(height: 24),
            Expanded(
              child: BlocBuilder<DoctorsBloc, DoctorsStates>(
                builder: (context, state) {
                  if (state is DoctorsLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                  if (state is DoctorsLoaded) {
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
                                    width: 110,
                                    height: 110,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => Container(
                                      width: 110,
                                      height: 110,
                                      color: Colors.grey.shade200,
                                      child: Icon(Icons.person, size: 40),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                  if (state is DoctorsError) {
                    return Text(state.message);
                  }
                  return SizedBox();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
