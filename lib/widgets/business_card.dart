
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:zoonify/models/business.dart';
import 'package:zoonify/utils/app_colors.dart';
import 'package:zoonify/utils/app_styles.dart';

class BusinessCard extends StatefulWidget {
  final Business business;

  const BusinessCard({super.key, required this.business});

  @override
  State<BusinessCard> createState() => _BusinessCardState();
}

class _BusinessCardState extends State<BusinessCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () => context.push('/business/${widget.business.id}'),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(AppStyles.radiusLg),
            border: Border.all(
              color: _isHovered ? AppColors.violet300 : AppColors.gray200,
            ),
            boxShadow: _isHovered ? AppStyles.shadowLg : AppStyles.shadowSm,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildHeader(),
              _buildBody(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(AppStyles.radiusLg),
        topRight: Radius.circular(AppStyles.radiusLg),
      ),
      child: Stack(
        children: [
          Image.network(
            widget.business.imageUrl,
            height: 150,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Positioned(
            top: AppStyles.spacingMd,
            right: AppStyles.spacingMd,
            child: _buildFavoriteButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildFavoriteButton() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.black.withOpacity(0.5),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: const Icon(Icons.favorite_border, color: AppColors.white),
        onPressed: () { /* Handle favorite */ },
      ),
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: const EdgeInsets.all(AppStyles.spacingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCategory(),
          const SizedBox(height: AppStyles.spacingXs),
          Text(widget.business.name, style: AppStyles.h5),
          const SizedBox(height: AppStyles.spacingXs),
          Text(widget.business.description, style: AppStyles.bodySm),
          const SizedBox(height: AppStyles.spacingSm),
          _buildRating(),
        ],
      ),
    );
  }

  Widget _buildCategory() {
    return Text(
      widget.business.category.toUpperCase(),
      style: AppStyles.bodyXs.copyWith(
        color: AppColors.violet600,
        fontWeight: FontWeight.bold,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildRating() {
    return Row(
      children: [
        const Icon(Icons.star, color: AppColors.yellow400, size: 20),
        const SizedBox(width: AppStyles.spacingXxs),
        Text(
          widget.business.rating.toString(),
          style: AppStyles.body.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(width: AppStyles.spacingXs),
        Text(
          '(${widget.business.reviewsCount} reviews)',
          style: AppStyles.bodySm.copyWith(color: AppColors.gray500),
        ),
      ],
    );
  }
}
