import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_colors.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool isEditing = false;

  // User data controllers
  final TextEditingController nameController = TextEditingController(text: "Rahul Sharma");
  final TextEditingController emailController = TextEditingController(text: "rahul.sharma@example.com");
  final TextEditingController phoneController = TextEditingController(text: "+91 98765 43210");

  final List<Map<String, dynamic>> recentOrders = [
    {
      "id": "#ORD-001",
      "date": "15 March 2026",
      "amount": "₹1,299",
      "status": "Delivered",
      "statusColor": AppColors.primary,
    },
    {
      "id": "#ORD-002",
      "date": "10 March 2026",
      "amount": "₹899",
      "status": "Delivered",
      "statusColor": AppColors.primary,
    },
    {
      "id": "#ORD-003",
      "date": "5 March 2026",
      "amount": "₹2,499",
      "status": "Processing",
      "statusColor": AppColors.accent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220.h,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.background,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: AppColors.primaryGradient,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24.r),
                    bottomRight: Radius.circular(24.r),
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 55.r,
                        backgroundColor: AppColors.white,
                        child: CircleAvatar(
                          radius: 52.r,
                          backgroundImage: NetworkImage(
                            "https://ui-avatars.com/api/?background=${AppColors.primary.value.toRadixString(16).substring(2)}&color=fff&name=Rahul+Sharma&size=100&length=2",
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        "Rahul Sharma",
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: AppColors.accent.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20.r),
                          border: Border.all(color: AppColors.accent, width: 0.5),
                        ),
                        child: Text(
                          "Premium Member",
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: AppColors.accent,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.edit_outlined, color: AppColors.white),
                onPressed: () {
                  setState(() {
                    isEditing = !isEditing;
                  });
                },
              ),
              IconButton(
                icon: Icon(Icons.settings_outlined, color: AppColors.white),
                onPressed: () {
                  // Settings functionality
                },
              ),
            ],
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Stats Cards
                  Row(
                    children: [
                      _buildStatCard("Total Orders", "28", Icons.shopping_bag_outlined, AppColors.primary),
                      SizedBox(width: 12.w),
                      _buildStatCard("Total Spent", "₹45,890", Icons.currency_rupee, AppColors.accent),
                      SizedBox(width: 12.w),
                      _buildStatCard("Points", "2,450", Icons.star_outline, AppColors.secondary),
                    ],
                  ),

                  SizedBox(height: 24.h),

                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(18.w),
                          child: Row(
                            children: [
                              Icon(Icons.person_outline, size: 22.sp, color: AppColors.primary),
                              SizedBox(width: 10.w),
                              Text(
                                "Personal Information",
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Divider(height: 0, thickness: 1, color: AppColors.background),

                        _buildInfoRow(
                          icon: Icons.person,
                          label: "Full Name",
                          value: nameController.text,
                          isEditing: isEditing,
                          controller: nameController,
                        ),

                        _buildInfoRow(
                          icon: Icons.email_outlined,
                          label: "Email Address",
                          value: emailController.text,
                          isEditing: isEditing,
                          controller: emailController,
                        ),

                        _buildInfoRow(
                          icon: Icons.phone_outlined,
                          label: "Phone Number",
                          value: phoneController.text,
                          isEditing: isEditing,
                          controller: phoneController,
                          isLast: true,
                        ),

                        if (isEditing)
                          Padding(
                            padding: EdgeInsets.all(18.w),
                            child: Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        isEditing = false;
                                      });
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text("Profile Updated Successfully!"),
                                          backgroundColor: AppColors.primary,
                                        ),
                                      );
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primary,
                                      foregroundColor: AppColors.white,
                                      padding: EdgeInsets.symmetric(vertical: 12.h),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12.r),
                                      ),
                                    ),
                                    child: Text("Save Changes"),
                                  ),
                                ),
                                SizedBox(width: 12.w),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () {
                                      setState(() {
                                        isEditing = false;
                                        nameController.text = "Rahul Sharma";
                                        emailController.text = "rahul.sharma@example.com";
                                        phoneController.text = "+91 98765 43210";
                                      });
                                    },
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: AppColors.textLight,
                                      side: BorderSide(color: AppColors.textLight.withOpacity(0.3)),
                                      padding: EdgeInsets.symmetric(vertical: 12.h),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12.r),
                                      ),
                                    ),
                                    child: Text("Cancel"),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  SizedBox(height: 24.h),

                  // Address Section
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.all(18.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.location_on_outlined, size: 22.sp, color: AppColors.primary),
                                  SizedBox(width: 10.w),
                                  Text(
                                    "Saved Addresses",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                              InkWell(
                                onTap: () {
                                  // Handle change address
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Change Address Clicked")),
                                  );
                                },
                                borderRadius: BorderRadius.circular(10.r),
                                child: Container(
                                  padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: AppColors.primary.withOpacity(0.3), width: 0.5),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: CustomText(
                                    "Change Address",
                                    fontSize: 12.sp,
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Divider(height: 0, thickness: 1, color: AppColors.background),
                        ListTile(
                          leading: CircleAvatar(
                            radius: 18.r,
                            backgroundColor: AppColors.secondary.withOpacity(0.2),
                            child: Icon(Icons.home, size: 18.sp, color: AppColors.primary),
                          ),
                          title: Text(
                            "Home",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                              color: AppColors.textDark,
                            ),
                          ),
                          subtitle: Text(
                            "123, Green Park Colony, New Delhi - 110001",
                            style: TextStyle(fontSize: 12.sp, color: AppColors.textLight),
                          ),
                        ),
                        ListTile(
                          leading: CircleAvatar(
                            radius: 18.r,
                            backgroundColor: AppColors.secondary.withOpacity(0.2),
                            child: Icon(Icons.work, size: 18.sp, color: AppColors.primary),
                          ),
                          title: Text(
                            "Office",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14.sp,
                              color: AppColors.textDark,
                            ),
                          ),
                          subtitle: Text(
                            "45, Cyber City, Gurugram - 122002",
                            style: TextStyle(fontSize: 12.sp, color: AppColors.textLight),
                          ),
                        ),
                        SizedBox(height: 8.h),
                      ],
                    ),
                  ),

                  SizedBox(height: 24.h),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(20.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(18.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.history, size: 22.sp, color: AppColors.primary),
                                  SizedBox(width: 10.w),
                                  Text(
                                    "Recent Orders",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.textDark,
                                    ),
                                  ),
                                ],
                              ),
                              TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                  foregroundColor: AppColors.primary,
                                ),
                                child: Text(
                                  "View All",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Divider(height: 0, thickness: 1, color: AppColors.background),
                        ...recentOrders.map((order) => _buildOrderTile(order)),
                      ],
                    ),
                  ),

                  SizedBox(height: 24.h),

                  Container(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        _showLogoutDialog(context);
                      },
                      icon: Icon(Icons.logout, color: Colors.red.shade400),
                      label: Text(
                        "Logout",
                        style: TextStyle(color: Colors.red.shade400, fontSize: 16.sp),
                      ),
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        side: BorderSide(color: Colors.red.shade200),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 32.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade100,
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22.sp),
            SizedBox(height: 8.h),
            Text(
              value,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            SizedBox(height: 4.h),
            Text(
              title,
              style: TextStyle(
                fontSize: 11.sp,
                color: AppColors.textLight,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    required bool isEditing,
    required TextEditingController controller,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(18.w),
          child: Row(
            children: [
              Icon(icon, size: 20.sp, color: AppColors.textLight),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 6.h),
                    if (isEditing)
                      TextFormField(
                        controller: controller,
                        style: TextStyle(fontSize: 14.sp, color: AppColors.textDark),
                        decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                          border: InputBorder.none,
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.primary.withOpacity(0.3)),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.primary, width: 2),
                          ),
                        ),
                      )
                    else
                      Text(
                        value,
                        style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textDark,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          Divider(height: 0, thickness: 1, color: AppColors.background),
      ],
    );
  }

  Widget _buildOrderTile(Map<String, dynamic> order) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h),
      leading: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: AppColors.secondary.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Icon(Icons.shopping_bag, color: AppColors.primary, size: 20.sp),
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            order["id"],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
              color: AppColors.textDark,
            ),
          ),
          Text(
            order["amount"],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
      subtitle: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            order["date"],
            style: TextStyle(fontSize: 11.sp, color: AppColors.textLight),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: (order["statusColor"] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(
              order["status"],
              style: TextStyle(
                fontSize: 10.sp,
                color: order["statusColor"],
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        title: Row(
          children: [
            Icon(Icons.logout, color: Colors.red.shade400, size: 24.sp),
            SizedBox(width: 10.w),
            Text("Logout", style: TextStyle(fontSize: 18.sp)),
          ],
        ),
        content: Text(
          "Are you sure you want to logout?",
          style: TextStyle(fontSize: 14.sp),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textLight,
            ),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Logged out successfully"),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: AppColors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            child: Text("Logout"),
          ),
        ],
      ),
    );
  }
}

class CustomText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final FontWeight fontWeight;

  const CustomText(
      this.text, {
        super.key,
        required this.fontSize,
        required this.color,
        this.fontWeight = FontWeight.normal,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        color: color,
        fontWeight: fontWeight,
      ),
    );
  }
}