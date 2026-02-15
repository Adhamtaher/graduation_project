import 'package:flutter/material.dart';
import 'package:graduation_project/core/color_manager.dart';

class Review extends StatelessWidget {
  const Review({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(top: 24),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/avatar2.png', scale: 12,),
                SizedBox(width: 12,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Jane cooper',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: ColorManager.textColor,
                                ),
                              ),
                              SizedBox(height: 4,),
                              Row(
                                children: [
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            'Today',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: ColorManager.secondaryColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4,),
                      Text(
                        'As someone who lives in a remote area with limited access to healthcare, this telemedicine app has been a game changer for me. I can easily schedule virtual appointments with doctors and get the care I need without having to travel long distances.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: ColorManager.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/avatar2.png', scale: 12,),
                SizedBox(width: 12,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Roberta fox',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: ColorManager.textColor,
                                ),
                              ),
                              SizedBox(height: 4,),
                              Row(
                                children: [
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            'Today',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: ColorManager.secondaryColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4,),
                      Text(
                        'I was initially skeptical about using a telemedicine app but this app has exceeded my expectations. The doctors are highly qualified and provide excellent care.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: ColorManager.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/avatar2.png', scale: 12,),
                SizedBox(width: 12,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Jane cooper',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: ColorManager.textColor,
                                ),
                              ),
                              SizedBox(height: 4,),
                              Row(
                                children: [
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            'Today',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: ColorManager.secondaryColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4,),
                      Text(
                        'I was initially skeptical about using a telemedicine app but this app has exceeded my expectations. The doctors are highly qualified and provide excellent care.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: ColorManager.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset('assets/avatar2.png', scale: 12,),
                SizedBox(width: 12,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Roberta cooper',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: ColorManager.textColor,
                                ),
                              ),
                              SizedBox(height: 4,),
                              Row(
                                children: [
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                  Icon(Icons.star_rounded, color: Colors.amber, size: 16),
                                ],
                              ),
                            ],
                          ),
                          Spacer(),
                          Text(
                            'Today',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: ColorManager.secondaryColor,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4,),
                      Text(
                        'As someone who lives in a remote area with limited access to healthcare, this telemedicine app has been a game changer for me. I can easily schedule virtual appointments with doctors and get the care I need without having to travel long distances.',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: ColorManager.secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
