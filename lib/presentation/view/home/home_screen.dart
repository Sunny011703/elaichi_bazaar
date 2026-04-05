import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:inox_project/data/dummy/dummy_category.dart';
import 'package:inox_project/presentation/viewmodel/category_view_model.dart';
import 'package:inox_project/presentation/widgets/custom_image.dart';
import 'package:inox_project/routes/navigation_helper.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:inox_project/core/constants/app_colors.dart';
import 'package:inox_project/presentation/widgets/CustomText.dart';
import 'package:inox_project/data/repositories/category_repository.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late CategoryViewModel _viewModel;

  @override
  void initState() {
    super.initState();

    final localDataSource = CategoryLocalDataSource();
    final repository = CategoryRepository(localDataSource: localDataSource);
    _viewModel = CategoryViewModel(repository: repository);
    _viewModel.loadCategories();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _viewModel,
      child: Scaffold(
        body: Consumer<CategoryViewModel>(
          builder: (context, viewModel, child) {
            if (viewModel.isLoading) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    LoadingAnimationWidget.staggeredDotsWave(
                      color: AppColors.primary,
                      size: 50.sp,
                    ),
                    SizedBox(height: 16.h),

                    CustomText(
                      "Loading...",
                      fontSize: 14.sp,
                      color: Colors.grey,
                    ),
                  ],
                ),
              );
            }

            if (viewModel.errorMessage != null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 64.sp,
                      color: Colors.red,
                    ),
                    SizedBox(height: 16.h),
                    CustomText(
                      viewModel.errorMessage!,
                      fontSize: 14.sp,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 16.h),
                    ElevatedButton(
                      onPressed: () => viewModel.loadCategories(),
                      child: CustomText("Retry"),
                    ),
                  ],
                ),
              );
            }

            return CustomScrollView(
              slivers: [
                SliverAppBar(
                  expandedHeight: 120.h,
                  pinned: true,
                  elevation: 0,
                  backgroundColor: AppColors.background,
                  flexibleSpace: FlexibleSpaceBar(
                    centerTitle: true,
                    title: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CustomText(
                          "🌿 Elaichi Bazaar",
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        LayoutBuilder(
                          builder: (context, constraints) {
                            double percent = (constraints.maxHeight - kToolbarHeight) /
                                (180.h - kToolbarHeight);
                            percent = 1 - percent.clamp(0.0, 1.0);

                            return Opacity(
                              opacity: percent,
                              child: SizedBox(
                                height: percent * 20,
                                child: CustomText(
                                  "Premium Cardamom Store",
                                  fontSize: 10.sp,
                                  color: Colors.white70,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(24.r),
                          bottomRight: Radius.circular(24.r),
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.spa,
                          size: 60.sp,
                          color: Colors.white54,
                        ),
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomText(
                              "Our Categories",
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w700,
                              color: AppColors.textDark,
                            ),
                            GestureDetector(
                              onTap: () {
                                // Navigate to all categories
                              },
                              child: CustomText(
                                "View All (${viewModel.categories.length})",
                                fontSize: 12.sp,
                                color: AppColors.primary,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.h),
                        SizedBox(
                          height: 120.h,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            padding: EdgeInsets.symmetric(horizontal: 5.w),
                            itemCount: viewModel.categories.length,
                            itemBuilder: (context, index) {
                              final category = viewModel.categories[index];
                              final isFirst = index == 0;
                              final isLast = index == viewModel.categories.length - 1;

                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                width: 90.w,
                                margin: EdgeInsets.only(
                                  left: isFirst ? 0 : 8.w,
                                  right: isLast ? 0 : 8.w, top: 4.h, bottom: 0.h,
                                ),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.white,
                                      AppColors.secondary.withOpacity(0.05),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(20.r),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.04),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                    BoxShadow(
                                      color: AppColors.primary.withOpacity(0.02),
                                      blurRadius: 4,
                                      offset: const Offset(0, 1),
                                    ),
                                  ],
                                  border: Border.all(
                                    color: AppColors.primary.withOpacity(0.1),
                                    width: 0.5,
                                  ),
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: () {
                                      debugPrint("Tapped: ${category.name}");
                                    },
                                    borderRadius: BorderRadius.circular(20.r),
                                    splashColor: AppColors.primary.withOpacity(0.1),
                                    highlightColor: AppColors.primary.withOpacity(0.05),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 8.w),
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        mainAxisSize: MainAxisSize.min, // Fixed
                                        children: [
                                          // Image Container
                                          Container(
                                            height: 55.h,
                                            width: 55.w,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.bottomRight,
                                                colors: [
                                                  AppColors.primary.withOpacity(0.1),
                                                  AppColors.secondary.withOpacity(0.05),
                                                ],
                                              ),
                                              borderRadius: BorderRadius.circular(16.r),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: AppColors.primary.withOpacity(0.1),
                                                  blurRadius: 6,
                                                  offset: const Offset(0, 2),
                                                ),
                                              ],
                                            ),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(15.r),
                                              child: CustomImage(
                                                image: category.image,
                                                height: 50.h,
                                                width: 50.w,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                          SizedBox(height: 2.h), // Reduced from 10 to 8
                                          // Text without SizedBox
                                          CustomText(
                                            category.name,
                                            fontSize: 10.sp,
                                            fontWeight: FontWeight.w600,
                                            textAlign: TextAlign.center,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            color: AppColors.textDark,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 0.h),
                    child: CustomText(
                      "This Time Items",
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.all(16.w),
                  sliver: SliverGrid(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.w,
                      mainAxisSpacing: 12.h,
                      childAspectRatio: 0.77,
                    ),
                    delegate: SliverChildBuilderDelegate(
                          (context, index) {
                        final category = viewModel.categories[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(16.r),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: () {
                                // ✅ Only one navigation - yahan se call karo
                                NavigationHelper.goToItemDetails(
                                  context,
                                  productImage: category.image,
                                  productName: category.name,
                                  productPrice: "${(index + 1) * 199}",
                                );
                              },
                              borderRadius: BorderRadius.circular(16.r),
                              splashColor: AppColors.primary.withOpacity(0.1),
                              child: Padding(
                                padding: EdgeInsets.all(12.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Stack(
                                      children: [
                                        Container(
                                          height: 100.h,
                                          width: double.infinity,
                                          decoration: BoxDecoration(
                                            color: AppColors.primary.withOpacity(0.05),
                                            borderRadius: BorderRadius.circular(12.r),
                                          ),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(12.r),
                                            child: CustomImage(
                                              image: category.image,
                                              height: 100.h,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          top: 8.h,
                                          left: 8.w,
                                          child: Container(
                                            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              borderRadius: BorderRadius.circular(4.r),
                                            ),
                                            child: CustomText(
                                              "${10 + index}% OFF",
                                              fontSize: 8.sp,
                                              color: Colors.white,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 8.h),
                                    CustomText(
                                      category.name,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      color: AppColors.textDark,
                                    ),
                                    SizedBox(height: 4.h),
                                    Row(
                                      children: [
                                        CustomText(
                                          "₹${(index + 1) * 199}",
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primary,
                                        ),
                                        SizedBox(width: 8.w),
                                        CustomText(
                                          "₹${(index + 1) * 299}",
                                          fontSize: 11.sp,
                                          color: Colors.red,
                                          lineThrough: true,
                                          lineThroughColor: Colors.red,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: viewModel.categories.length,
                    ),
                  ),
                )
              ],
            );
          },
        ),
      ),
    );
  }
}