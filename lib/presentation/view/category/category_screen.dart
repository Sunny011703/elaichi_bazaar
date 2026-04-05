import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/data/dummy/dummy_category.dart';
import 'package:inox_project/data/repositories/category_repository.dart';
import 'package:inox_project/presentation/viewmodel/category_view_model.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';
import 'package:inox_project/presentation/widgets/custom_image.dart';
import 'package:inox_project/routes/navigation_helper.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  int selectedIndex = 0;
  late Future<List<dynamic>> _futureCategories;

  final List<String> categories = [
    "All",
    "Fruits",
    "Vegetables",
    "Dairy",
    "Bakery",
    "Snacks",
  ];

  final List<IconData> icons = [
    Icons.category,
    Icons.apple,
    Icons.eco,
    Icons.local_drink,
    Icons.bakery_dining,
    Icons.fastfood,
  ];

  @override
  void initState() {
    super.initState();
    _futureCategories = loadCategories();
  }

  Future<List<dynamic>> loadCategories() async {
    final localDataSource = CategoryLocalDataSource();
    final repository = CategoryRepository(localDataSource: localDataSource);
    final viewModel = CategoryViewModel(repository: repository);
    await viewModel.loadCategories();
    return viewModel.categories;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: 110.h,
            width: double.infinity,
            padding: EdgeInsets.only(top: 60.h, bottom: 10),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40.r),
                bottomRight: Radius.circular(40.r),
              ),
            ),
            child: const Center(
              child: CustomText(
                "Category",
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),

          Expanded(
            child: Row(
              children: [
                Container(
                  width: 90.w,
                  color: Colors.white,
                  child: ListView.builder(
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      bool isSelected = selectedIndex == index;
                      return GestureDetector(
                        onTap: () => setState(() => selectedIndex = index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          margin: EdgeInsets.symmetric(vertical: 6.h, horizontal: 6.w),
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.green.withOpacity(0.1) : Colors.transparent,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border(
                              left: BorderSide(
                                color: isSelected ? Colors.green : Colors.transparent,
                                width: 3,
                              ),
                            ),
                          ),
                          child: Column(
                            children: [
                              Icon(
                                icons[index],
                                color: isSelected ? Colors.green : Colors.grey,
                                size: 22.sp,
                              ),
                              SizedBox(height: 4.h),
                              CustomText(
                                  categories[index],
                                fontSize: 11.sp,
                                  maxLines: 1,
                                  textAlign: TextAlign.center,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                  color: isSelected ? Colors.green : Colors.grey[700]
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                        color: Colors.grey.shade50,
                        child: CustomText(
                          categories[selectedIndex],
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                          fontSize: 18.sp,
                        ),
                      ),

                      Expanded(
                        child: FutureBuilder<List<dynamic>>(
                          future: _futureCategories,
                          builder: (context, snapshot) {
                            if (snapshot.connectionState == ConnectionState.waiting) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    LoadingAnimationWidget.staggeredDotsWave(
                                      color: AppColors.primary,
                                      size: 50.sp,
                                    ),
                                  ],
                                ),
                              );
                            }

                            if (snapshot.hasError) {
                              return Center(
                                child: CustomText(
                                  "Error: ${snapshot.error}",
                                  fontSize: 14,
                                  color: Colors.red,
                                ),
                              );
                            }

                            final categories = snapshot.data ?? [];

                            if (categories.isEmpty) {
                              return const Center(
                                child: CustomText(
                                  "No categories available",
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              );
                            }

                            return GridView.builder(
                              padding: EdgeInsets.all(12.w),
                              itemCount: categories.length,
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12.w,
                                mainAxisSpacing: 12.h,
                                childAspectRatio: 0.77,
                              ),
                              itemBuilder: (context, index) {
                                final category = categories[index];
                                return GestureDetector(
                                  onTap: () {
                                    NavigationHelper.goToItemDetails(
                                      context,
                                      productImage: category.image,
                                      productName: category.name,
                                      productPrice: "${(index + 1) * 199}",
                                    );
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(14.r),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black12,
                                          blurRadius: 6,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 100.h,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade200,
                                            borderRadius: BorderRadius.vertical(top: Radius.circular(14.r)),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.vertical(top: Radius.circular(14.r)),
                                            child: CustomImage(
                                              image: category.image,
                                              height: 100.h,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),

                                        Padding(
                                          padding: EdgeInsets.all(8.w),
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              CustomText(
                                                category.name,
                                                maxLines: 2,
                                                overflow: TextOverflow.ellipsis,
                                                fontSize: 11.sp,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.textDark,
                                              ),
                                              SizedBox(height: 4.h),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

}