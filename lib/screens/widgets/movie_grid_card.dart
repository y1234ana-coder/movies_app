import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/common/data/mock_movies_data.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/common/theme/app_color.dart';
import 'package:movies_app/common/theme/text_style.dart';

class MovieGridCard extends StatelessWidget {
  final MockMovieItem movie;
  final VoidCallback? onTap;

  const MovieGridCard({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            fit: FlexFit.loose,
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      movie.imagePath,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 8,
                    left: 8,
                    child: _RatingBadge(rating: movie.rating),
                  ),
                ],
              ),
            ),
          ),
          const Gap(8),
          Flexible(
            child: Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.style14w500.copyWith(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingBadge extends StatelessWidget {
  final double rating;

  const _RatingBadge({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Assets.icons.star.svg(
            width: 14,
            height: 14,
            colorFilter: const ColorFilter.mode(
              AppColor.btncolor,
              BlendMode.srcIn,
            ),
          ),
          const Gap(4),
          Text(
            rating.toStringAsFixed(1),
            style: AppTextStyle.style12w500.copyWith(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
