import 'package:flutter/material.dart';
import 'package:movies_app/common/gen/assets.gen.dart';
import 'package:movies_app/common/theme/app_color.dart';
import 'package:movies_app/common/theme/text_style.dart';

class SearchBarWidget extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onFilterTap;

  const SearchBarWidget({
    super.key,
    this.controller,
    this.hintText = 'Marvel',
    this.onChanged,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColor.surfaceDark,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const SizedBox(width: 14),
          Assets.icons.searsh.svg(
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              Colors.white70,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              style: AppTextStyle.style14w400.copyWith(color: Colors.white),
              cursorColor: AppColor.btncolor,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTextStyle.style14w400.copyWith(
                  color: Colors.white54,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          IconButton(
            onPressed: onFilterTap,
            icon: const Icon(
              Icons.tune_rounded,
              color: Colors.white70,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }
}
