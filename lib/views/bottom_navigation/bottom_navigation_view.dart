import 'package:e_commerse/controllers/cart_controller.dart';
import 'package:e_commerse/controllers/category_controller.dart';
import 'package:e_commerse/controllers/products_controller.dart';
import 'package:e_commerse/controllers/profile_controller.dart';
import 'package:e_commerse/core/utils/size_config.dart';
import 'package:e_commerse/widgets/custom_text.dart';
import 'package:e_commerse/views/cart/cart_view.dart';
import 'package:e_commerse/views/home/view/home_view.dart';
import 'package:e_commerse/views/profile/view/profile_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _selectedIndex = 0;
  final ProductsController productController = Get.put(ProductsController());
  final CategoryController categoryController = Get.put(CategoryController());
  final CartController cartController = Get.put(CartController());
  final ProfileController profileController = ProfileController();

  Future<void> loadData() async {
    await productController.getProducts();
    await categoryController.getCategories();
    cartController.getCart();
  }

  List<Widget> _pages = [];

  void _onItemTapped(int index) async {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      loadData();
    } else if (index == 1) {
      cartController.getCart();
    }
  }

  @override
  void initState() {
    loadData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _pages = [
      HomeScreen(),
      CartScreen(),
      ProfileScreen(),
    ];
    return WillPopScope(
      onWillPop: () async {
        bool shouldExit = false;
        if (_selectedIndex == 0) {
          shouldExit = await showDialog(
              barrierDismissible: true,
              context: context,
              builder: (BuildContext context) {
                return Dialog(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17)),
                  backgroundColor: Colors.white,
                  child: SizedBox(
                      height: sizeHelper.getWidgetHeight(200),
                      width: sizeHelper.getWidgetWidth(190),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: sizeHelper.getWidgetWidth(10),
                            vertical: sizeHelper.getWidgetHeight(10)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.exit_to_app_rounded,
                              size: sizeHelper.getWidgetHeight(35),
                              color: Colors.blue,
                            ),
                            SizedBox(height: sizeHelper.getWidgetHeight(5)),
                            CustomText(
                              fontSize: sizeHelper.getTextSize(17),
                              text: "Exit App",
                              fontWeight: FontWeight.bold,
                              textColor: Colors.blue,
                            ),
                            SizedBox(height: sizeHelper.getWidgetHeight(5)),
                            CustomText(
                              fontSize: sizeHelper.getTextSize(15),
                              text: "Are you sure you want to exit the app?",
                              fontWeight: FontWeight.w400,
                              textColor: Color(0XFF000000),
                              align: TextAlign.center,
                            ),
                            SizedBox(height: sizeHelper.getWidgetHeight(10)),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).pop(false);
                                  },
                                  child: Container(
                                    height: sizeHelper.getWidgetHeight(35),
                                    width: sizeHelper.getWidgetWidth(80),
                                    decoration: BoxDecoration(
                                        color: const Color(0XFFF2F4F9),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Center(
                                        child: CustomText(
                                      fontSize: sizeHelper.getTextSize(16),
                                      text: "No",
                                      fontWeight: FontWeight.w400,
                                      textColor: Color(0XFF585858),
                                    )),
                                  ),
                                ),
                                SizedBox(width: sizeHelper.getWidgetWidth(30)),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.of(context).pop(true);
                                  },
                                  child: Container(
                                    height: sizeHelper.getWidgetHeight(35),
                                    width: sizeHelper.getWidgetWidth(80),
                                    decoration: BoxDecoration(
                                        color: Colors.blue,
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Center(
                                        child: CustomText(
                                      fontSize: sizeHelper.getTextSize(16),
                                      text: "Yes",
                                      fontWeight: FontWeight.w400,
                                      textColor: Color(0XFFFFFFFF),
                                    )),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      )),
                );
              });
        }

        return shouldExit;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: _pages[_selectedIndex],
        bottomNavigationBar: Container(
            decoration: BoxDecoration(color: Colors.white),
            child: BottomNavigationBar(
              enableFeedback: false,
              selectedLabelStyle: TextStyle(
                  fontSize: sizeHelper.getTextSize(12),
                  fontWeight: FontWeight.w600,
                  color: Colors.blue),
              unselectedLabelStyle: TextStyle(
                  fontSize: sizeHelper.getTextSize(12),
                  fontWeight: FontWeight.w500,
                  color: Colors.grey),
              items: [
                BottomNavigationBarItem(
                  icon: Padding(
                      padding: EdgeInsets.only(
                          bottom: sizeHelper.getWidgetHeight(7)),
                      child: Icon(_selectedIndex == 0
                          ? Icons.dashboard
                          : Icons.dashboard_outlined)),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                    icon: Padding(
                        padding: EdgeInsets.only(
                            bottom: sizeHelper.getWidgetHeight(7)),
                        child: Icon(_selectedIndex == 1
                            ? Icons.shopping_bag
                            : Icons.shopping_bag_outlined)),
                    label: 'Cart'),
                BottomNavigationBarItem(
                    icon: Padding(
                        padding: EdgeInsets.only(
                            bottom: sizeHelper.getWidgetHeight(7)),
                        child: Icon(_selectedIndex == 2
                            ? Icons.person_2
                            : Icons.person_2_outlined)),
                    label: 'Profile'),
              ],
              type: BottomNavigationBarType.fixed,
              currentIndex: _selectedIndex,
              selectedItemColor: Colors.blue,
              iconSize: 20,
              onTap: _onItemTapped,
              unselectedItemColor: Colors.grey,
              selectedFontSize: sizeHelper.getTextSize(11),
              unselectedFontSize: sizeHelper.getTextSize(11),
              backgroundColor: Colors.white,
              elevation: 2,
            )),
      ),
    );
  }
}
