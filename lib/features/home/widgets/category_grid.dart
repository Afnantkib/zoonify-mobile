
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zoonify/utils/app_colors.dart';
import 'package:zoonify/utils/app_styles.dart';
import 'package:zoonify/utils/constants.dart';

class CategoryGrid extends StatelessWidget {
  const CategoryGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: AppStyles.spacingMd,
        mainAxisSpacing: AppStyles.spacingMd,
        childAspectRatio: 1.0,
      ),
      itemCount: AppConstants.categories.length,
      itemBuilder: (context, index) {
        final category = AppConstants.categories[index];
        return _CategoryCard(
          name: category['name'] as String,
          icon: category['icon'] as IconData,
        );
      },
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final String name;
  final IconData icon;

  const _CategoryCard({
    required this.name,
    required this.icon,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => context.push('/search?category=${widget.name}'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: _isHovered ? AppColors.violet50 : AppColors.white,
            borderRadius: BorderRadius.circular(AppStyles.radiusLg),
            border: Border.all(
              color: _isHovered ? AppColors.violet200 : AppColors.gray200,
            ),
            boxShadow: _isHovered ? AppStyles.shadowMd : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                widget.icon,
                size: 32,
                color: _isHovered ? AppColors.violet600 : AppColors.gray600,
              ),
              const SizedBox(height: AppStyles.spacingSm),
              Text(
                widget.name,
                style: AppStyles.bodySm.copyWith(
                  fontWeight: FontWeight.w600,
                  color: _isHovered ? AppColors.violet600 : AppColors.gray900,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
