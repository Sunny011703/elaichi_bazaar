import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/presentation/widgets/CustomHeader.dart';
import 'package:inox_project/routes/navigation_helper.dart';
import 'package:inox_project/routes/route_names.dart';

class CheckOutScreen extends StatefulWidget {
  const CheckOutScreen({super.key});

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  String selectedAddress = "Home";
  String selectedPaymentMethod = "COD";
  bool agreeTerms = false;

  // Cart items data
  final List<Map<String, dynamic>> cartItems = [
    {
      "name": "Organic Almonds",
      "quantity": 2,
      "price": 599,
      "image": "🥜",
      "unit": "250g",
    },
    {
      "name": "Premium Dates",
      "quantity": 1,
      "price": 899,
      "image": "🌴",
      "unit": "500g",
    },
    {
      "name": "Raw Honey",
      "quantity": 1,
      "price": 450,
      "image": "🍯",
      "unit": "1kg",
    },
  ];

  // Addresses data
  final List<Map<String, dynamic>> addresses = [
    {
      "type": "Home",
      "address": "123, Green Park Colony",
      "city": "New Delhi - 110001",
      "phone": "+91 98765 43210",
      "isDefault": true,
    },
    {
      "type": "Office",
      "address": "45, Cyber City",
      "city": "Gurugram - 122002",
      "phone": "+91 98765 43211",
      "isDefault": false,
    },
  ];

  // Delivery charges based on order total
  double get subtotal {
    double total = 0;
    for (var item in cartItems) {
      total += (item["price"] as int) * (item["quantity"] as int);
    }
    return total;
  }

  double get deliveryCharge => subtotal > 1000 ? 0 : 50;
  double get tax => subtotal * 0.05;
  double get total => subtotal + deliveryCharge + tax;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Column(
        children: [
          CustomHeader(
            title: "Check Out",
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
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    color: AppColors.white,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildProgressStep(1, "Cart", true),
                        _buildProgressLine(true),
                        _buildProgressStep(2, "Checkout", true),
                        _buildProgressLine(false),
                        _buildProgressStep(3, "Payment", false),
                      ],
                    ),
                  ),

                  SizedBox(height: 12.h),


                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade100,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(16.w),
                          child: Row(
                            children: [
                              Icon(Icons.payment_outlined, size: 22.sp, color: AppColors.primary),
                              SizedBox(width: 10.w),
                              Text(
                                "Payment Method",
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

                        _buildPaymentTile(
                          "Cash on Delivery",
                          "Pay when you receive the order",
                          Icons.money_off_csred,
                          "COD",
                          selectedPaymentMethod == "COD",
                        ),

                        _buildPaymentTile(
                          "Credit / Debit Card",
                          "Visa, Mastercard, RuPay",
                          Icons.credit_card,
                          "Card",
                          selectedPaymentMethod == "Card",
                        ),

                        _buildPaymentTile(
                          "UPI",
                          "Google Pay, PhonePe, Paytm",
                          Icons.qr_code_scanner,
                          "UPI",
                          selectedPaymentMethod == "UPI",
                        ),

                        // Net Banking
                        _buildPaymentTile(
                          "Net Banking",
                          "All major banks",
                          Icons.account_balance,
                          "NetBanking",
                          selectedPaymentMethod == "NetBanking",
                          isLast: true,
                        ),
                      ],
                    ),
                  ),

                  // Delivery Instructions
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade100,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(16.w),
                          child: Row(
                            children: [
                              Icon(Icons.note_alt_outlined, size: 22.sp, color: AppColors.primary),
                              SizedBox(width: 10.w),
                              Text(
                                "Delivery Instructions",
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
                        Padding(
                          padding: EdgeInsets.all(16.w),
                          child: TextField(
                            maxLines: 2,
                            decoration: InputDecoration(
                              hintText: "Leave at door, ring bell, etc.",
                              hintStyle: TextStyle(fontSize: 12.sp, color: AppColors.textLight),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(color: AppColors.background),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(color: AppColors.background),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(color: AppColors.primary),
                              ),
                              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Order Summary
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade100,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.all(16.w),
                          child: Row(
                            children: [
                              Icon(Icons.receipt_outlined, size: 22.sp, color: AppColors.primary),
                              SizedBox(width: 10.w),
                              Text(
                                "Order Summary",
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
                        Padding(
                          padding: EdgeInsets.all(16.w),
                          child: Column(
                            children: [
                              _buildSummaryRow("Subtotal", "₹${subtotal.toStringAsFixed(0)}"),
                              SizedBox(height: 12.h),
                              _buildSummaryRow("Delivery Charge", deliveryCharge == 0 ? "Free" : "₹${deliveryCharge.toStringAsFixed(0)}"),
                              SizedBox(height: 12.h),
                              _buildSummaryRow("Tax (GST 5%)", "₹${tax.toStringAsFixed(0)}"),
                              Divider(height: 24.h, thickness: 1, color: AppColors.background),
                              _buildSummaryRow(
                                "Total Amount",
                                "₹${total.toStringAsFixed(0)}",
                                isTotal: true,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Terms and Conditions
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: Row(
                      children: [
                        Checkbox(
                          value: agreeTerms,
                          onChanged: (value) {
                            setState(() {
                              agreeTerms = value ?? false;
                            });
                          },
                          activeColor: AppColors.primary,
                          checkColor: AppColors.white,
                          side: BorderSide(color: AppColors.textLight.withOpacity(0.3)),
                        ),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              text: "I agree to the ",
                              style: TextStyle(fontSize: 12.sp, color: AppColors.textLight),
                              children: [
                                TextSpan(
                                  text: "Terms & Conditions",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                TextSpan(text: " and ", style: TextStyle(color: AppColors.textLight)),
                                TextSpan(
                                  text: "Privacy Policy",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),

          // Bottom Place Order Button
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 10,
                  offset: Offset(0, -5),
                ),
              ],
            ),
            child: SafeArea(
              child: ElevatedButton(
                onPressed: agreeTerms ? _placeOrder : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  minimumSize: Size(double.infinity, 50.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  elevation: 0,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Place Order",
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Text(
                        "₹${total.toStringAsFixed(0)}",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressStep(int step, String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 30.w,
          height: 30.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isActive ? AppColors.primary : AppColors.background,
            border: Border.all(
              color: isActive ? AppColors.primary : AppColors.textLight.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: Center(
            child: Text(
              step.toString(),
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.bold,
                color: isActive ? AppColors.white : AppColors.textLight,
              ),
            ),
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          style: TextStyle(
            fontSize: 10.sp,
            color: isActive ? AppColors.primary : AppColors.textLight,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressLine(bool isActive) {
    return Container(
      width: 40.w,
      height: 2.h,
      margin: EdgeInsets.symmetric(horizontal: 8.w),
      color: isActive ? AppColors.primary : AppColors.background,
    );
  }

  Widget _buildAddressTile(Map<String, dynamic> address) {
    bool isSelected = selectedAddress == address["type"];
    return RadioListTile<String>(
      value: address["type"],
      groupValue: selectedAddress,
      onChanged: (value) {
        setState(() {
          selectedAddress = value!;
        });
      },
      activeColor: AppColors.primary,
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      title: Row(
        children: [
          Text(
            address["type"],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14.sp,
              color: AppColors.textDark,
            ),
          ),
          if (address["isDefault"] == true)
            Container(
              margin: EdgeInsets.only(left: 8.w),
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.3),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "Default",
                style: TextStyle(
                  fontSize: 9.sp,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 4.h),
          Text(
            address["address"],
            style: TextStyle(fontSize: 12.sp, color: AppColors.textLight),
          ),
          Text(
            address["city"],
            style: TextStyle(fontSize: 12.sp, color: AppColors.textLight),
          ),
          SizedBox(height: 4.h),
          Text(
            "Phone: ${address["phone"]}",
            style: TextStyle(fontSize: 11.sp, color: AppColors.textLight),
          ),
        ],
      ),
    );
  }

  Widget _buildCartItem(Map<String, dynamic> item) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Row(
        children: [
          Container(
            width: 50.w,
            height: 50.w,
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Center(
              child: Text(
                item["image"],
                style: TextStyle(fontSize: 28.sp),
              ),
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item["name"],
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  "${item["unit"]} • Qty: ${item["quantity"]}",
                  style: TextStyle(fontSize: 11.sp, color: AppColors.textLight),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "₹${(item["price"] as int) * (item["quantity"] as int)}",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                "₹${item["price"]}/pc",
                style: TextStyle(fontSize: 10.sp, color: AppColors.textLight),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentTile(String title, String subtitle, IconData icon, String value, bool isSelected, {bool isLast = false}) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, size: 20.sp, color: AppColors.primary),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
              color: AppColors.textDark,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: TextStyle(fontSize: 11.sp, color: AppColors.textLight),
          ),
          trailing: Radio<String>(
            value: value,
            groupValue: selectedPaymentMethod,
            onChanged: (val) {
              setState(() {
                selectedPaymentMethod = val!;
              });
            },
            activeColor: AppColors.primary,
          ),
          onTap: () {
            setState(() {
              selectedPaymentMethod = value;
            });
          },
        ),
        if (!isLast)
          Divider(height: 0, thickness: 1, color: AppColors.background),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isTotal ? 16.sp : 14.sp,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? AppColors.textDark : AppColors.textLight,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: isTotal ? 18.sp : 14.sp,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
            color: isTotal ? AppColors.primary : AppColors.textDark,
          ),
        ),
      ],
    );
  }

  void _placeOrder() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.r)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                color: AppColors.secondary.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle,
                color: AppColors.primary,
                size: 60.sp,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              "Order Placed Successfully!",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              "Your order has been confirmed. You will receive a confirmation message shortly.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.sp, color: AppColors.textLight),
            ),
            SizedBox(height: 20.h),
            ElevatedButton(
              onPressed: () {
                NavigationHelper.goToDashboard(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                minimumSize: Size(double.infinity, 45.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              child: Text("Continue Shopping"),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddressDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Select Address",
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            SizedBox(height: 16.h),
            ...addresses.map((address) => ListTile(
              leading: Icon(Icons.location_on, color: AppColors.primary),
              title: Text(address["type"]),
              subtitle: Text(address["address"]),
              trailing: Radio<String>(
                value: address["type"],
                groupValue: selectedAddress,
                onChanged: (value) {
                  setState(() {
                    selectedAddress = value!;
                  });
                  Navigator.pop(context);
                },
                activeColor: AppColors.primary,
              ),
            )),
            SizedBox(height: 16.h),
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                // Add new address functionality
              },
              icon: Icon(Icons.add, color: AppColors.primary),
              label: Text(
                "Add New Address",
                style: TextStyle(color: AppColors.primary),
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: Size(double.infinity, 45.h),
                side: BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
            ),
            SizedBox(height: 20.h),
          ],
        ),
      ),
    );
  }
}