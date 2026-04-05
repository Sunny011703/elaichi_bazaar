import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/core/constants/app_images.dart';
import 'package:inox_project/presentation/widgets/CustomHeader.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';
import 'package:inox_project/presentation/widgets/custom_button.dart';
import 'package:inox_project/presentation/widgets/custom_image.dart';
import 'package:inox_project/routes/navigation_helper.dart';
import 'package:inox_project/routes/route_names.dart';

class AddToCartScreen extends StatefulWidget {
  const AddToCartScreen({super.key});

  @override
  State<AddToCartScreen> createState() => _AddToCartScreenState();
}

class _AddToCartScreenState extends State<AddToCartScreen> {
  List<Map<String, dynamic>> cartItems = [
    {
      "name": "Green Elaichi",
      "weight": "250gm",
      "price": 199,
      "image": AppAssets.elaichiImg2,
      "qty": 1,
    },
    {
      "name": "Black Pepper",
      "weight": "500gm",
      "price": 299,
      "image": AppAssets.elaichiImg1,
      "qty": 1,
    },
  ];

  int getTotalPrice() {
    int total = 0;
    for (var item in cartItems) {
      total += (item["price"] as int) * (item["qty"] as int);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          CustomHeader(
            title: "My Cart",
            onBack: () {
              if (context.canPop()) {
                context.pop();
              } else {
                context.go(RouteNames.dashboard);
              }
            },
            gradient: AppColors.primaryGradient,
          ),

          SizedBox(height: 10.h),
        Expanded(
          child: Column(
            children: [
              /// 🔥 LIST (SCROLLABLE)
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  itemCount: cartItems.length,
                  itemBuilder: (context, index) {
                    final item = cartItems[index];

                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: Container(
                        padding: EdgeInsets.all(10.w),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(14.r),
                          boxShadow: [
                            BoxShadow(color: Colors.black12, blurRadius: 6),
                          ],
                        ),
                        child: Row(
                          children: [
                            /// IMAGE
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10.r),
                              child: CustomImage(
                                image: item["image"],
                                height: 80.h,
                                width: 80.w,
                                fit: BoxFit.cover,
                              ),
                            ),

                            SizedBox(width: 10.w),

                            /// DETAILS
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomText(
                                    item["name"],
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13.sp,
                                  ),
                                  SizedBox(height: 4.h),

                                  CustomText(
                                    item["weight"],
                                    fontSize: 11.sp,
                                    color: Colors.grey,
                                  ),

                                  SizedBox(height: 6.h),

                                  CustomText(
                                    "₹${item["price"]}",
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14.sp,
                                    color: AppColors.primary,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(width: 8.w), // ✅ spacing fix

                            /// 🔥 QTY CONTROLLER
                            Container(
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.primary),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Row(
                                children: [
                                  _qtyButton(Icons.remove, () {
                                    if (item["qty"] > 1) {
                                      setState(() {
                                        item["qty"]--;
                                      });
                                    }
                                  }),
                                  Padding(
                                    padding:
                                    EdgeInsets.symmetric(horizontal: 8.w),
                                    child: Text("${item["qty"]}"),
                                  ),
                                  _qtyButton(Icons.add, () {
                                    setState(() {
                                      item["qty"]++;
                                    });
                                  }),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              SafeArea(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(14.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 6),
                    ],
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(16.r), 
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CustomText(
                            "Delivery Address",
                            fontSize: 12.sp,
                            color: Colors.grey,
                          ),
                          GestureDetector(
                            onTap: () {
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 10.w),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.textLight, width: 0.2),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: CustomText(
                                "Change Address",
                                fontSize: 12.sp,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                
                      CustomText(
                        "Lucknow, Uttar Pradesh",
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                
                      SizedBox(height: 12.h),
                
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CustomText(
                                "Total",
                                fontSize: 12.sp,
                                color: Colors.grey,
                              ),
                              CustomText(
                                "₹${getTotalPrice()}",
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ],
                          ),
                
                          Spacer(),
                
                          SizedBox(
                            width: 140.w,
                            child: CustomButton(
                              text: "Checkout",
                              onTap: () {
                                NavigationHelper.goToCheckOut(context);
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),

        ],
      ),
    );
  }



  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Icon(icon, size: 16.sp, color: AppColors.primary),
      ),
    );
  }

}