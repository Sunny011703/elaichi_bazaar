import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/presentation/widgets/CustomOutlinedButton.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';
import 'package:inox_project/presentation/widgets/InfoTile.dart';
import 'package:inox_project/presentation/widgets/custom_button.dart';
import 'package:inox_project/presentation/widgets/custom_image.dart';
import 'package:inox_project/routes/navigation_helper.dart';

class DetailScreen extends StatefulWidget {
  final String? productName;
  final String? productImage;
  final String? productPrice;

  const DetailScreen({
    super.key,
    this.productName,
    this.productImage,
    this.productPrice,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int quantity = 1;

  final List<String> weightList = ["250gm", "500gm", "1kg", "2kg"];

  String selectedWeight = "250gm";


  final List<String> features = [
    "100% Authentic Product",
    "Free Shipping on orders above ₹499",
    "7 Days Return Policy",
    "Secure Payments",
    "Secure Payments",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280.h,
            pinned: true,
            elevation: 0,
            backgroundColor: AppColors.primary,
            leading: Container(
              width: 36.w,
              height: 36.h,
              margin: EdgeInsets.all(6.w),
              padding: EdgeInsets.only(left: 10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.3),
                    Colors.white.withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(30.r),
                border: Border.all(
                  color: Colors.white.withOpacity(0.2),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: AppColors.primary,
                  size: 18.sp,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ),
            actions: [
              Container(
                margin: EdgeInsets.only(right: 8.w),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.3),
                      Colors.white.withOpacity(0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.share, color: AppColors.primary, size: 18.sp),
                ),
              ),
              Container(
                margin: EdgeInsets.only(right: 16.w),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.3),
                      Colors.white.withOpacity(0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(30.r),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.favorite_border, color:AppColors.primary, size: 18.sp),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              background: Stack(
                fit: StackFit.expand,
                children: [
                  CustomImage(
                    image: widget.productImage ?? "assets/images/placeholder.jpg",
                    height: double.infinity,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.6),
                        ],
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0.h,
                    left: 0.w,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withOpacity(0.2),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(20.r),
                        ),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.3),
                          width: 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 8,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rate_rounded,
                            size: 16.sp,
                            color: Colors.amber,
                          ),
                          SizedBox(width: 6.w),
                          CustomText(
                            "4.5",
                            fontSize: 14.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          SizedBox(width: 6.w),
                          CustomText(
                            "(Excellent)",
                            fontSize: 10.sp,
                            color: Colors.white70,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    widget.productName ?? "Green Elaichi Essentials",
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      CustomText(
                        "₹${widget.productPrice ?? "199"}",
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 12.w),
                      CustomText(
                        "₹299",
                        fontSize: 16.sp,
                        color: Colors.red,
                        lineThrough: true,
                        lineThroughColor: Colors.red,
                      ),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  SizedBox(
                    height: 33.h,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      shrinkWrap: true,
                      physics: const BouncingScrollPhysics(),
                      itemCount: weightList.length,
                      itemBuilder: (context, index) {
                        final weight = weightList[index];
                        final isSelected = selectedWeight == weight;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedWeight = weight;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: EdgeInsets.only(right: 12.w),
                            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : AppColors.background,
                              borderRadius: BorderRadius.circular(12.r),
                              border: Border.all(
                                color: isSelected ? AppColors.primary : Colors.black.withOpacity(0.2),
                                width: 1.5,
                              ),
                            ),
                            child: CustomText(
                              weight,
                              color: isSelected ? Colors.white : AppColors.textDark,
                              fontSize: 11.sp,
                              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20.h),

                  
                  CustomText(
                    'Description',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),

                  SizedBox(height: 6.h),
                  CustomText(
                    "Experience the authentic taste and aroma of premium quality ${widget.productName ?? "Green Elaichi"}. "
                        "Sourced directly from the finest farms, this product is carefully selected and processed to retain "
                        "its natural freshness, rich flavor, and long-lasting fragrance. Perfect for your daily culinary needs, "
                        "it adds a delightful touch to your teas, sweets, biryanis, and traditional dishes.",
                    fontSize: 11.sp,
                    color: AppColors.textLight,
                    height: 1.7,
                  ),
                  SizedBox(height: 20.h),

                  CustomText(
                    'Key Features',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                  SizedBox(height: 12.h),

                  Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: Column(
                      children: [
                        InfoTile(
                          icon: Icons.verified,
                          title: "100% Organic & Natural",
                          subtitle: "No chemicals or additives",
                          iconColor: AppColors.primary,
                          bgColor: AppColors.primary.withOpacity(0.1),
                        ),

                        InfoTile(
                          icon: Icons.eco,
                          title: "Freshly Harvested",
                          subtitle: "Directly from farms",
                          iconColor: AppColors.primary,
                          bgColor: AppColors.primary.withOpacity(0.1),
                        ),
                        InfoTile(
                          icon: Icons.local_shipping,
                          title: "Free Shipping",
                          subtitle: "On orders above ₹499",
                          iconColor: AppColors.primary,
                          bgColor: AppColors.primary.withOpacity(0.1),
                        ),
                        InfoTile(
                          icon: Icons.security,
                          title: "Premium Quality",
                          subtitle: "Hand-picked & graded",
                          iconColor: AppColors.primary,
                          bgColor: AppColors.primary.withOpacity(0.1),
                        ),
                        InfoTile(
                          icon: Icons.science,
                          title: "Rich Aroma",
                          subtitle: "Strong natural fragrance",
                          iconColor: AppColors.primary,
                          bgColor: AppColors.primary.withOpacity(0.1),
                        ),
                        InfoTile(
                          icon: Icons.medication,
                          title: "Health Benefits",
                          subtitle: "Good for digestion",
                          iconColor: AppColors.primary,
                          bgColor: AppColors.primary.withOpacity(0.1),
                        ),
                        InfoTile(
                          icon: Icons.repeat,
                          title: "Easy Returns",
                          subtitle: "7 days return policy",
                          iconColor: AppColors.primary,
                          bgColor: AppColors.primary.withOpacity(0.1),
                        ),
                        InfoTile(
                          icon: Icons.payment,
                          title: "Secure Payments",
                          subtitle: "100% safe checkout",
                          iconColor: AppColors.primary,
                          bgColor: AppColors.primary.withOpacity(0.1),
                        ),
                      ],
                    ),
                  ),
                  CustomText(
                    'About this Product',
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                  SizedBox(height: 12.h),
                  Container(
                    padding: EdgeInsets.all(12.w),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.03),
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          "Premium Quality",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                        SizedBox(height: 4.h),
                        CustomText(
                          "Our ${widget.productName ?? "Green Elaichi"} is sourced from the best farms, ensuring superior quality and freshness. "
                              "Each pod is carefully hand-picked and processed to lock in the natural aroma and essential oils.",
                          fontSize: 11.sp,
                          color: Colors.grey[600],
                          height: 1.4,
                        ),
                        SizedBox(height: 12.h),

                        CustomText(
                          "Why Choose This?",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                        SizedBox(height: 4.h),
                        CustomText(
                          "• Authentic taste with strong natural fragrance\n"
                              "• Perfect for tea, coffee, desserts, and biryani\n"
                              "• Long shelf life when stored properly\n"
                              "• No artificial colors or preservatives\n"
                              "• Rich in antioxidants and essential oils",
                          fontSize: 11.sp,
                          color: Colors.grey[600],
                          height: 1.4,
                        ),
                        SizedBox(height: 12.h),

                        CustomText(
                          "Best Uses",
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                        SizedBox(height: 4.h),
                        CustomText(
                          "• Tea & Coffee Flavoring\n"
                              "• Sweet Dishes & Desserts \n"
                              "• Biryani & Rice Dishes \n"
                              "• Traditional Ayurvedic Remedies \n"
                              "• Mouth Freshener",
                          fontSize: 11.sp,
                          color: Colors.grey[600],
                          height: 1.4,
                        ),



                    // Container(
                    //   padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    //   decoration: BoxDecoration(
                    //     color: AppColors.primary.withOpacity(0.08),
                    //     borderRadius: BorderRadius.circular(20.r),
                    //     border: Border.all(
                    //       color: AppColors.primary.withOpacity(0.2),
                    //       width: 0.5,
                    //     ),
                    //   ),
                    //   child: CustomText(
                    //     text,
                    //     fontSize: 11.sp,
                    //     color: AppColors.primary,
                    //     fontWeight: FontWeight.w500,
                    //   ),
                    // );
                      ],
                    ),
                  ),

                  SizedBox(height: 20.h),
                  CustomText(
                    'Key Benefits',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                  SizedBox(height: 12.h),

                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: [
                      _buildBenefitChip("✓ 100% Organic"),
                      _buildBenefitChip("✓ Strong "),
                      _buildBenefitChip("✓ Freshly"),
                      _buildBenefitChip("✓ Rich Flavor"),
                      _buildBenefitChip("✓ Freshly"),
                      _buildBenefitChip("✓ No Additives"),
                      _buildBenefitChip("✓ Premium Quality"),
                      _buildBenefitChip("✓ Perfect for Tea"),
                      _buildBenefitChip("✓ Great for Biryani"),
                      _buildBenefitChip("✓ Ideal for Sweets"),
                      _buildBenefitChip("✓ Ayurvedic Benefits"),
                    ],
                  ),

                  SafeArea(
                    child: Row(
                      children: [
                        Expanded(child: CustomOutlineButton(
                          text: "Add to Cart",
                          onTap: () {
                            NavigationHelper.goToOrder(context);
                          },
                          borderColor: AppColors.textLight,
                          textColor: AppColors.textDark,
                        ),),
                        SizedBox(width: 12.w),
                    
                        Expanded(
                          child:CustomButton(text: "Buy Now", onTap: (){
                            NavigationHelper.goToCheckOut(context);
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          width: 0.5,
        ),
      ),
      child: CustomText(
        text,
        fontSize: 11.sp,
        color: AppColors.primary,
        fontWeight: FontWeight.w500,
      ),
    );
  }

}