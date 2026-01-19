import 'package:creaditsea/app/constants/AppImages.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppDecorations.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SecondSlide extends StatelessWidget {
  const SecondSlide({
    super.key,
    required PageController pageController,
    required int pageCount,
  }) : _pageController = pageController,
       _pageCount = pageCount;
  final PageController _pageController;
  final int _pageCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Gap(AppSpacing.spaceXl),
        Image.asset(width: AppSizes.profileImageXxxxl, AppImages.appFullLogo),
        Gap(AppSpacing.spaceLg),
        Container(
          height: AppSizes.profileImageXxxl,
          width: AppSizes.profileImageXxxl,
          decoration: AppDecorations.commonCardDecoration(
            borderColor: Colors.transparent,
            backgroundColor: Colors.white24,
          ),
          child: Stack(
            children: [
              Center(
                child: SvgPicture.asset(
                  height: 60,
                  width: 60,
                  "assets/svgs/instant.svg",
                  colorFilter: ColorFilter.mode(
                    AppColors.iconDarkColor,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              Positioned(
                bottom: -5,
                right: -5,
                child: SvgPicture.asset(
                  height: 50,
                  width: 50,
                  "assets/svgs/discount_half.svg",
                  colorFilter: ColorFilter.mode(
                    Colors.white24,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
        ),
        Gap(AppSpacing.spaceLg),
        Text(
          "Instant Loan Approval",
          style: AppTextStyle.labelLarge(
            context,
          ).copyWith(color: AppColors.textDark),
        ),
        Gap(AppSpacing.spaceLg),
        Text(
          "Users will receive approval within minutes",
          style: AppTextStyle.labelSmall(
            context,
          ).copyWith(color: AppColors.textDark.withValues(alpha: 0.5)),
        ),
        Gap(AppSpacing.spaceLg),
        SmoothPageIndicator(
          controller: _pageController, // PageController
          count: _pageCount,
          effect: ExpandingDotsEffect(
            dotColor: Colors.white38,
            activeDotColor: Colors.white,
            dotHeight: 8,
            dotWidth: 10,
          ),
          onDotClicked: (index) {},
        ),
      ],
    );
  }
}
