import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';

import 'package:mvp_mentoring_app/src/res/values/colors.dart';

class UserCard extends StatelessWidget {
  final String avatar;
  final String name;
  final String subtitle; // e.g. job or category
  final String? score; // e.g. "4.9" or "5"
  final Widget? statusWidget; // e.g. Text with colored status
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color textColor;

  const UserCard({
    super.key,
    required this.avatar,
    required this.name,
    required this.subtitle,
    this.score,
    this.statusWidget,
    required this.onTap,
    this.backgroundColor = CL_WHITE,
    this.textColor = CL_BLACK,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12.0),
      padding: const EdgeInsets.symmetric(
          horizontal: 16.0, vertical: 14.0),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(50.0),
          bottomLeft: Radius.circular(50.0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            avatar.isEmpty
                ? Container(
                    height: 48.0,
                    width: 48.0,
                    decoration: const BoxDecoration(
                      color: CL_SILVER_LIGHT,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        name.isNotEmpty ? name[0] : '',
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                        ),
                      ),
                    ),
                  )
                : CircleAvatar(
                    backgroundColor: CL_SILVER_LIGHT,
                    backgroundImage: avatar.startsWith('http')
                        ? NetworkImage(avatar)
                        : AssetImage(avatar) as ImageProvider,
                    radius: 24.0,
                  ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(height: 2.0),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 14.0,
                      color: CL_GREY,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  if (statusWidget != null)
                    statusWidget!
                  else if (score != null)
                    Row(
                      children: [
                        Text(
                          score!,
                          style: const TextStyle(
                            fontSize: 14.0,
                            color: CL_GREY,
                          ),
                        ),
                        const SizedBox(width: 4.0),
                        const Icon(Icons.favorite,
                            color: CL_FUCHSIA, size: 16.0),
                      ],
                    ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: textColor),
              ),
              child: RotatedBox(
                quarterTurns: 2,
                child: SvgPicture.asset(
                  'assets/images/ic-chevron-back.svg',
                  height: 16.0,
                  colorFilter:
                      ColorFilter.mode(textColor, BlendMode.srcIn),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
