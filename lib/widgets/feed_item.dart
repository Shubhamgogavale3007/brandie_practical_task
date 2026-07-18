import 'package:brandie_app/controllers/dashboard_controller.dart';
import 'package:brandie_app/core/app_colors.dart';
import 'package:brandie_app/core/app_images.dart';
import 'package:brandie_app/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/dashboard_model.dart';

class FeedItem extends StatefulWidget {
  final DashboardDataModel data;
  final int index;
  final int totalCount;

  const FeedItem({
    super.key,
    required this.data,
    required this.index,
    required this.totalCount,
  });

  @override
  State<FeedItem> createState() => _FeedItemState();
}

class _FeedItemState extends State<FeedItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(-0.2, 0.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          widget.data.imagePath,
          fit: BoxFit.cover,
          gaplessPlayback: true,
        ),

        Positioned(
          top: 17,
          left: 16,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.whiteColor, width: 1),
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://i.pravatar.cc/150?u=amanda',
                    fit: BoxFit.cover,
                    cacheWidth: 132,
                    cacheHeight: 132,
                    errorBuilder: (context, error, stackTrace) {
                      return const Center(
                        child: Icon(
                          Icons.person,
                          size: 25,
                          color: AppColors.whiteColor,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF85A1), Color(0xFFBA92FF)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          color: AppColors.whiteColor,
                          size: 14,
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'Ready to share',
                          style: TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'High-converting in Oriflame Community',
                    style: TextStyle(
                      color: AppColors.whiteColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      shadows: [
                        Shadow(color: AppColors.blackColor, blurRadius: 4),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        Positioned(
          top: 17,
          right: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.lightGreyColor.withValues(alpha: 0.39),
              borderRadius: BorderRadius.circular(38),
            ),
            child: Text(
              '${widget.index} of ${widget.totalCount}',
              style: const TextStyle(
                color: AppColors.whiteColor,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),

        Positioned(
          left: 16,
          right: 16,
          bottom: 16,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Music Recommendation
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.lightGreyColor.withValues(alpha: .39),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.music_note,
                          color: AppColors.whiteColor,
                          size: 18,
                        ),
                        const SizedBox(width: 4),
                        RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 13,
                            ),
                            children: [
                              const TextSpan(
                                text: 'Recommended: ',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              TextSpan(
                                text: widget.data.recommendedFrom,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              TextSpan(
                                text: ' by ${widget.data.recommendedBy}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),

                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.lightGreyColor.withValues(alpha: .39),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.data.description,
                          maxLines: widget.data.isExpanded ? null : 2,
                          overflow: widget.data.isExpanded
                              ? null
                              : TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.whiteColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        if (widget.data.isExpanded) ...[
                          Text(
                            widget.data.tags,
                            style: const TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Use my referral code: ${widget.data.referralCode}\nUse my referral link: ${widget.data.referralLink}',
                            style: const TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                Get.find<DashboardController>().toggleExpansion(
                                  widget.index - 1,
                                );
                              },
                              child: Text(
                                widget.data.isExpanded
                                    ? 'See Less'
                                    : 'See More',
                                style: const TextStyle(
                                  color: AppColors.greyColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            InkWell(
                              onTap: () async {
                                final result = await Get.toNamed(
                                  AppRoutes.editCaption,
                                  arguments: widget.data.description,
                                );
                                if (result != null && result is String) {
                                  Get.find<DashboardController>().updateCaption(
                                    widget.index - 1,
                                    result,
                                  );
                                }
                              },
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.edit,
                                    color: AppColors.whiteColor,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 3),
                                  const Text(
                                    'Edit Caption',
                                    style: TextStyle(
                                      color: AppColors.whiteColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      const Text(
                        'Quick share to: ',
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          child: Row(
                            children: [
                              _buildSocialIcon(images: AppImages.instagram),
                              _buildSocialIcon(images: AppImages.facebook),
                              _buildSocialIcon(images: AppImages.tikTok),
                              _buildSocialIcon(images: AppImages.whatsapp),
                              _buildSocialIcon(
                                images: AppImages.whatsappBusiness,
                              ),
                              _buildSocialIcon(images: AppImages.telegram),
                              _buildSocialIcon(images: AppImages.mail),
                              _buildSocialIcon(images: AppImages.social),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcon({required String images}) {
    return Container(
      height: 32,
      width: 32,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.lightGreyColor2.withValues(alpha: .25),
        shape: BoxShape.circle,
      ),
      child: ClipOval(child: Image.asset(images, fit: BoxFit.contain)),
    );
  }
}
