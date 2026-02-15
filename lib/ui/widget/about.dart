import 'package:flutter/material.dart';
import 'package:graduation_project/core/color_manager.dart';
import 'package:graduation_project/model/doctor.dart';

class About extends StatelessWidget {
  final Doctor doctor;

  const About({super.key, required this.doctor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'About me',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: ColorManager.textColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '${doctor.name} is the top most ${doctor.specialization} ${doctor.degree} in Christ Hospital at London. She achieved several awards for her wonderful contribution in medical field. She is available for private consultation.',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: ColorManager.secondaryColor,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Working hours',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: ColorManager.textColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Monday: ${doctor.startTime} - ${doctor.endTime}',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: ColorManager.secondaryColor,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Price',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: ColorManager.textColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Price: ${doctor.price} EGP',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: ColorManager.secondaryColor,
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Contact info',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
              color: ColorManager.textColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Phone number: ${doctor.phone}',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: ColorManager.secondaryColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Email: ${doctor.email}',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 16,
              color: ColorManager.secondaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
