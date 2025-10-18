import 'package:e_commerse/controllers/auth_controller.dart';
import 'package:e_commerse/core/utils/size_config.dart';
import 'package:e_commerse/views/bottom_navigation/bottom_navigation_view.dart';
import 'package:e_commerse/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthController authController = Get.put(AuthController());
  final formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void onLogin() {
    if (formKey.currentState!.validate()) {
      if (emailController.text.trim().isNotEmpty &&
          passwordController.text.trim().isNotEmpty) {
        authController.login(
            emailController.text, passwordController.text, context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(
        () {
          if (authController.isSuccess.value) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => BottomNavigation()),
                (Route<dynamic> route) => false,
              );
            });
          }
          return Padding(
            padding: EdgeInsets.all(sizeHelper.getWidgetWidth(24)),
            child: Form(
              key: formKey,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CustomText(
                        fontSize: sizeHelper.getTextSize(28),
                        text: "Login",
                        fontWeight: FontWeight.w900,
                        textColor: Colors.black,
                      ),
                      SizedBox(height: sizeHelper.getWidgetHeight(40)),
                      TextFormField(
                        cursorColor: Colors.black,
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          labelText: 'Email',
                          labelStyle:
                              TextStyle(fontSize: sizeHelper.getTextSize(12)),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.black)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          if (!value.contains('@')) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: sizeHelper.getWidgetHeight(20)),
                      TextFormField(
                        controller: passwordController,
                        obscureText: true,
                        cursorColor: Colors.black,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10)),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(color: Colors.black)),
                          labelStyle:
                              TextStyle(fontSize: sizeHelper.getTextSize(11)),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          if (value.length < 3) {
                            return 'Password must be at least 3 characters';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: sizeHelper.getWidgetHeight(30)),
                      authController.isLoading.value
                          ? SizedBox(
                              height: sizeHelper.getWidgetHeight(50),
                              child: ElevatedButton(
                                  onPressed: onLogin,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue,
                                    padding: EdgeInsets.symmetric(
                                        vertical:
                                            sizeHelper.getWidgetHeight(12)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: SizedBox(
                                      height: sizeHelper.getWidgetHeight(20),
                                      width: sizeHelper.getWidgetHeight(20),
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                      ))),
                            )
                          : SizedBox(
                              height: sizeHelper.getWidgetHeight(50),
                              child: ElevatedButton(
                                onPressed: onLogin,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue,
                                  padding: EdgeInsets.symmetric(
                                      vertical: sizeHelper.getWidgetHeight(12)),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                child: CustomText(
                                  fontSize: sizeHelper.getTextSize(14),
                                  text: "Login",
                                  fontWeight: FontWeight.w500,
                                  textColor: Colors.white,
                                ),
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
