import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graduation_project/core/color_manager.dart';
import 'package:graduation_project/logic/user_update/bloc.dart';
import 'package:graduation_project/logic/user_update/event.dart';
import 'package:graduation_project/logic/user_update/state.dart';
import 'package:graduation_project/model/user_model.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class UserUpdate extends StatefulWidget {
  const UserUpdate({super.key});

  @override
  State<UserUpdate> createState() => _UserUpdateState();
}

class _UserUpdateState extends State<UserUpdate> {
  bool editName = false;
  bool editEmail = false;
  bool editPhone = false;

  final nameFocus = FocusNode();
  final emailFocus = FocusNode();
  final phoneFocus = FocusNode();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  File? _profilePic;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickPic() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
    );

    if (image == null) return;

    final dir = await getApplicationDocumentsDirectory();
    final savedImage = File('${dir.path}/profile_avatar.png');

    await File(image.path).copy(savedImage.path);
    imageCache.clear();
    imageCache.clearLiveImages();

    setState(() {
      _profilePic = savedImage;
    });
  }

  Future<void> _loadPic() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/profile_avatar.png');

    if (file.existsSync()) {
      setState(() {
        _profilePic = file;
      });
    }
  }


  void _submitUpdate(BuildContext context) {
    if (emailController.text.isEmpty ||
        phoneController.text.isEmpty ||
        nameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please fill all fields',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    final model = UserModel(
      name: nameController.text,
      email: emailController.text,
      phone: phoneController.text,
      gender: "0",
      password: '',
    );

    context.read<UserUpdateBloc>().add(UserUpdateSubmitted(model));
  }

  @override
  void initState() {
    super.initState();
    _loadPic();
    context.read<UserUpdateBloc>().add(FetchUserProfile());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          'Personal information',
          style: TextStyle(
            color: ColorManager.textColor,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.white,
      ),
      body: BlocConsumer<UserUpdateBloc, UserUpdateStates>(
        listener: (context, state) async {
          if (state is UserUpdateLoaded) {
            nameController.text = state.user.name;
            emailController.text = state.user.email;
            phoneController.text = state.user.phone;
          }

          if (state is UserUpdateSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  'Profile updated successfully',
                  style: TextStyle(color: Colors.white),
                ),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                duration: Duration(seconds: 3),
              ),
            );
            Navigator.pop(context, true);
          }

          if (state is UserUpdateError) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is UserUpdateLoading) {
            return Center(child: CircularProgressIndicator());
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Center(
                    child: GestureDetector(
                      onTap: _pickPic,
                      child: Stack(
                        children: [
                          Container(
                            width: 120,
                            height: 120,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: _profilePic != null
                                    ? FileImage(_profilePic!)
                                    : AssetImage('assets/avatar.png')
                                          as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.shade50,
                                border: Border.all(
                                  width: 4,
                                  color: Colors.white,
                                ),
                              ),
                              child: Image.asset('assets/pen.png', scale: 30),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 52),
                  TextField(
                    controller: nameController,
                    readOnly: !editName,
                    focusNode: nameFocus,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      labelStyle: TextStyle(
                        color: ColorManager.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      filled: true,
                      fillColor: editName
                          ? Colors.white
                          : Color.fromRGBO(253, 253, 255, 1),
                      suffixIcon: IconButton(
                        icon: Image.asset('assets/pen.png', scale: 24),
                        onPressed: () {
                          setState(() {
                            editName = true;
                          });
                          nameFocus.requestFocus();
                        },
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(237, 237, 237, 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    controller: emailController,
                    readOnly: !editEmail,
                    focusNode: emailFocus,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: TextStyle(
                        color: ColorManager.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      filled: true,
                      fillColor: editEmail
                          ? Colors.white
                          : Color.fromRGBO(253, 253, 255, 1),
                      suffixIcon: IconButton(
                        icon: Image.asset('assets/pen.png', scale: 24),
                        onPressed: () {
                          setState(() {
                            editEmail = true;
                          });
                          emailFocus.requestFocus();
                        },
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(237, 237, 237, 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    enabled: false,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      hintText: '**********',
                      hintStyle: TextStyle(
                        color: ColorManager.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(237, 237, 237, 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  TextField(
                    keyboardType: TextInputType.phone,
                    focusNode: phoneFocus,
                    controller: phoneController,
                    readOnly: !editPhone,
                    decoration: InputDecoration(
                      labelText: 'Phone',
                      labelStyle: TextStyle(
                        color: ColorManager.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      filled: true,
                      fillColor: editPhone
                          ? Colors.white
                          : Color.fromRGBO(253, 253, 255, 1),
                      suffixIcon: IconButton(
                        icon: Image.asset('assets/pen.png', scale: 24),
                        onPressed: () {
                          setState(() {
                            editPhone = true;
                          });
                          phoneFocus.requestFocus();
                        },
                      ),
                      prefixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(width: 16),
                          Image.asset('assets/flag.png', height: 18),
                          SizedBox(width: 8),
                          Icon(Icons.keyboard_arrow_down_outlined, size: 14),
                          SizedBox(width: 8),
                          Container(
                            height: 24,
                            width: 1,
                            color: Color.fromRGBO(194, 194, 194, 1),
                          ),
                          SizedBox(width: 8),
                        ],
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        vertical: 18,
                        horizontal: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: Color.fromRGBO(237, 237, 237, 1),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  SizedBox(height: 24),
                  Text(
                    'When you set up your personal information settings, you should take care to provide accurate information.',
                    style: TextStyle(
                      color: ColorManager.secondaryColor,
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                    ),
                  ),
                  SizedBox(height: 56),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () => _submitUpdate(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Save',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
