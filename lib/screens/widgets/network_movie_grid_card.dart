import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/common/theme/app_color.dart';
import 'package:movies_app/common/theme/text_style.dart';
import 'package:movies_app/models/List_movies.dart';

class NetworkMovieGridCard extends StatelessWidget {
  final Movies movie;
  final VoidCallback? onTap;

  const NetworkMovieGridCard({super.key, required this.movie, this.onTap});

  @override
  Widget build(BuildContext context) {
    final imageUrl = movie.mediumCoverImage ?? movie.largeCoverImage ?? '';

    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            fit: FlexFit.loose,
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: imageUrl.isEmpty
                    ? Container(
                        color: Colors.grey.shade800,
                        child: const Center(
                          child: Icon(Icons.movie, color: Colors.white54, size: 38),
                        ),
                      )
                    : CachedNetworkImage(
                        imageUrl: imageUrl,
                        fit: BoxFit.cover,
                        placeholder: (context, url) => Container(
                          color: Colors.grey.shade900,
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: Colors.grey.shade900,
                          child: const Center(
                            child: Icon(Icons.broken_image, color: Colors.white54, size: 38),
                          ),
                        ),
                      ),
              ),
            ),
          ),
          const Gap(8),
          Flexible(
            child: Text(
              movie.title ?? movie.titleEnglish ?? 'Unknown',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyle.style14w500.copyWith(color: Colors.white),
            ),
          ),
          const Gap(4),
          Text(
            movie.rating != null ? movie.rating!.toStringAsFixed(1) : 'N/A',
            style: AppTextStyle.style12w500.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
