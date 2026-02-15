import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:graduation_project/core/color_manager.dart';
import 'package:graduation_project/logic/book_appointment/bloc.dart';
import 'package:graduation_project/logic/book_appointment/event.dart';
import 'package:graduation_project/logic/book_appointment/state.dart';
import 'package:graduation_project/model/appointment_model.dart';

import '../model/doctor.dart';
import 'appointment_summary.dart';

class BookAppointment extends StatefulWidget {
  final Doctor doctor;

  const BookAppointment({super.key, required this.doctor});

  @override
  State<BookAppointment> createState() => _BookAppointmentState();
}

class _BookAppointmentState extends State<BookAppointment> {
  int selectedDateIndex = 0;
  String? selectedTime;
  String selectedType = "In person";
  String get selectedDate =>
      dates[selectedDateIndex]['date']!;

  final List<Map<String, String>> dates = [
    {"day": "Mon", "date": "16"},
    {"day": "Tue", "date": "17"},
    {"day": "Wed", "date": "18"},
    {"day": "Thu", "date": "20"},
    {"day": "Fri", "date": "22"},
  ];

  final List<String> times = [
    "08:00 AM",
    "08:30 AM",
    "09:00 AM",
    "09:30 AM",
    "10:00 AM",
    "11:00 AM",
  ];

  String convertTo24Hour(String time) {
    final format = DateFormat("hh:mm a");
    final dateTime = format.parse(time);
    return DateFormat("HH:mm:ss").format(dateTime);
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
          'Book appointment',
          style: TextStyle(
            color: ColorManager.textColor,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 24, right: 24, top: 32, bottom: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Select date',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: ColorManager.textColor,
                ),
              ),
              SizedBox(height: 24),
              SizedBox(
                height: 64,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: dates.length,
                  itemBuilder: (context, index) {
                    final isSelected = selectedDateIndex == index;

                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedDateIndex = index;
                        });
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 12),
                        width: isSelected ? 64 : 52,
                        height: isSelected ? 64 : 48,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? ColorManager.primaryColor
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              dates[index]["day"]!,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.grey,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              dates[index]["date"]!,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: isSelected ? Colors.white : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 40),
              Text(
                'Available time',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: ColorManager.textColor,
                ),
              ),
              SizedBox(height: 24),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: times.map((time) {
                  final isSelected = selectedTime == time;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedTime = time;
                      });
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.4,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? ColorManager.primaryColor
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        time,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : Colors.grey,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: 40),
              Text(
                'Appointment type',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: ColorManager.textColor,
                ),
              ),
              SizedBox(height: 24),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedType = 'In person';
                  });
                },
                child: Row(
                  children: [
                    Image.asset('assets/person.png', scale: 12),
                    SizedBox(width: 12),
                    Text(
                      'In person',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: ColorManager.textColor,
                      ),
                    ),
                    Spacer(),
                    Radio<String>(
                      value: 'In person',
                      groupValue: selectedType,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        selectedType = value!;
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectedType = 'Video call';
                  });
                },
                child: Row(
                  children: [
                    Image.asset('assets/videocall.png', scale: 12),
                    SizedBox(width: 12),
                    Text(
                      'Video call',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: ColorManager.textColor,
                      ),
                    ),
                    Spacer(),
                    Radio<String>(
                      value: 'Video call',
                      groupValue: selectedType,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        selectedType = value!;
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              BlocConsumer<AppointmentBloc, AppointmentState>(
                listener: (context, state) {
                  if (state is AppointmentLoaded) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AppointmentSummary(
                          doctor: widget.doctor,
                          date: "2026-02-$selectedDate",
                          time: selectedTime!,
                          type: selectedType,
                        ),
                      ),
                    );
                  }

                  if (state is AppointmentError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(state.message)),
                    );
                  }
                },
                builder: (context, state) {
                  return SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: state is AppointmentLoading
                          ? null
                          : () {
                        if (selectedTime == null) {
                          ScaffoldMessenger.of(context)
                              .showSnackBar(
                            const SnackBar(
                              content:
                              Text("Please select time"),
                            ),
                          );
                          return;
                        }

                        final selectedDate =
                        dates[selectedDateIndex]['date']!;
                        final convertedTime =
                        convertTo24Hour(selectedTime!);

                        final fullDateTime =
                            "2026-02-$selectedDate $convertedTime";

                        final appointment = Appointment(
                          doctorId: widget.doctor.id,
                          startTime: fullDateTime,
                        );

                        context.read<AppointmentBloc>().add(
                          BookAppointmentSubmitted(
                              appointment),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        ColorManager.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(16),
                        ),
                      ),
                      child: state is AppointmentLoading
                          ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                          : const Text(
                        'Confirm booking',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
