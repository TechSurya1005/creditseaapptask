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

class FirstSlide extends StatelessWidget {
  const FirstSlide({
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
        Wrap(
          spacing: AppSpacing.spaceXl,
          runSpacing: AppSpacing.spaceXl,
          alignment: WrapAlignment.center,
          children: [
            for (int i = 0; i < 4; i += 2)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int j = i; j < i + 2 && j < 4; j++)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.spaceXl / 2,
                      ),
                      child: SizedBox(
                        width: 80,
                        height: 80,
                        child: Container(
                          decoration: AppDecorations.commonCardDecoration(
                            backgroundColor: Colors.grey.shade400.withOpacity(
                              0.3,
                            ),
                            borderColor: Colors.transparent,
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(AppSpacing.spaceXl),
                            child: SvgPicture.asset(
                              [
                                'assets/svgs/car.svg',
                                'assets/svgs/two_wheeler.svg',
                                'assets/svgs/laptop.svg',
                                'assets/svgs/mobile.svg',
                              ][j],
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
          ],
        ),
        Gap(AppSpacing.spaceLg),
        Text(
          "Flexible Loan Options",
          style: AppTextStyle.labelLarge(
            context,
          ).copyWith(color: AppColors.textDark),
        ),
        Gap(AppSpacing.spaceLg),
        Text(
          "Loan types to cater to different financial needs",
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
