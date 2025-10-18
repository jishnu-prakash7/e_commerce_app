import 'package:cached_network_image/cached_network_image.dart';
import 'package:e_commerse/controllers/profile_controller.dart';
import 'package:e_commerse/core/constants/shared_preferences.dart';
import 'package:e_commerse/core/utils/size_config.dart';
import 'package:e_commerse/widgets/custom_snackbar.dart';
import 'package:e_commerse/widgets/custom_text.dart';
import 'package:e_commerse/views/auth/login_view.dart';
import 'package:e_commerse/views/profile/widgets/profile_shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ProfileController profileController = ProfileController();

  @override
  void initState() {
    profileController.getProfile();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: CustomText(
          fontSize: sizeHelper.getTextSize(25),
          text: "Profile",
          fontWeight: FontWeight.w900,
          textColor: Colors.black,
        ),
        backgroundColor: Colors.white,
      ),
      body: Obx(() {
        if (profileController.isLoading.value) {
          return buildShimmer();
        }

        if (profileController.isFailed.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomText(
                  fontSize: sizeHelper.getTextSize(15),
                  text: "Something went wrong",
                  fontWeight: FontWeight.w400,
                ),
                SizedBox(
                  height: sizeHelper.getWidgetHeight(15),
                ),
                InkWell(
                  onTap: () async {
                  await  profileController.getProfile();
                  }, 
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: sizeHelper.getWidgetWidth(15),
                          vertical: sizeHelper.getWidgetHeight(5)),
                      child: CustomText(
                        fontSize: sizeHelper.getTextSize(15),
                        text: "Retry",
                        textColor: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
              ],
            ),
          );
        }
        return Padding(
          padding:
              EdgeInsets.symmetric(vertical: sizeHelper.getWidgetHeight(10)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ClipOval(
                    child: CachedNetworkImage(
                        height: sizeHelper.getWidgetWidth(150),
                        width: sizeHelper.getWidgetWidth(150),
                        imageUrl: profileController.profileData.value.avatar)),
                SizedBox(height: sizeHelper.getWidgetHeight(20)),
                CustomText(
                  fontSize: sizeHelper.getTextSize(24),
                  text: profileController.profileData.value.name,
                  fontWeight: FontWeight.bold,
                  textColor: Colors.black,
                ),
                SizedBox(height: sizeHelper.getWidgetHeight(8)),
                CustomText(
                  fontSize: sizeHelper.getTextSize(16),
                  text: profileController.profileData.value.email,
                  fontWeight: FontWeight.normal,
                  textColor: Colors.grey,
                ),
                SizedBox(height: sizeHelper.getWidgetHeight(20)),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    profileController.profileData.value.role,
                    style: TextStyle(
                        fontSize: sizeHelper.getTextSize(14),
                        fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: sizeHelper.getWidgetHeight(20)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.calendar_today,
                        size: sizeHelper.getTextSize(18), color: Colors.grey),
                    SizedBox(width: sizeHelper.getWidgetWidth(6)),
                    Text(
                      "Joined on ${DateFormat('dd MMM yyyy').format(DateTime.parse(profileController.profileData.value.creationAt.toString()))}",
                      style: TextStyle(
                          fontSize: sizeHelper.getTextSize(14),
                          color: Colors.grey),
                    ),
                  ],
                ),
                SizedBox(height: sizeHelper.getWidgetHeight(30)),
                ElevatedButton.icon(
                  onPressed: () {
                    showLogoutDialog(context);
                  },
                  icon: const Icon(
                    Icons.logout,
                    color: Colors.white,
                  ),
                  label: CustomText(
                    fontSize: sizeHelper.getTextSize(15),
                    text: "Logout",
                    fontWeight: FontWeight.w600,
                    textColor: Colors.white,
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                  ),
                )
              ],
            ),
          ),
        );
      }),
    );
  }
}

Future<void> showLogoutDialog(BuildContext context) async {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(sizeHelper.getWidgetHeight(30)),
        ),
        title: CustomText(
          fontSize: sizeHelper.getTextSize(18),
          text: "Logout",
          fontWeight: FontWeight.bold,
        ),
        content: CustomText(
          fontSize: sizeHelper.getTextSize(15),
          text: "Are you sure you want to logout?",
          fontWeight: FontWeight.w400,
          textColor: Colors.black,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: CustomText(
              fontSize: sizeHelper.getTextSize(15),
              text: "Cancel",
              fontWeight: FontWeight.w600,
              textColor: Colors.grey,
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: EdgeInsets.symmetric(
                horizontal: sizeHelper.getWidgetWidth(20),
                vertical: sizeHelper.getWidgetHeight(10),
              ),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(sizeHelper.getWidgetHeight(8)),
              ),
            ),
            onPressed: () async {
              await SharedPrefsData.clearSession();
              if (!context.mounted) return;
              customSnackbar(context, "Logged out successfully");
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => LoginScreen()),
                (Route<dynamic> route) => false,
              );
            },
            child: CustomText(
              fontSize: sizeHelper.getTextSize(15),
              text: "Logout",
              fontWeight: FontWeight.w600,
              textColor: Colors.white,
            ),
          ),
        ],
      );
    },
  );
}
