import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:mvp_mentoring_app/src/res/constants/main.dart';
import 'package:mvp_mentoring_app/src/res/values/colors.dart';

class MentorsCard extends StatelessWidget {
  final String avatar;
  final String jobs;
  final String name;
  final Function onAction;
  final double score;
  final Color backgroundColor;
  final Color textColor;

  MentorsCard({
    this.avatar = '',
    this.jobs = '',
    this.name = '',
    this.onAction = onGimmickEvent,
    this.score = 0.0,
    this.backgroundColor = CL_WHITE,
    this.textColor = CL_BLACK,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(50.0),
          bottomLeft: Radius.circular(50.0),
        ),
        color: backgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(
          horizontal: 16.0, vertical: 14.0),
      child: InkWell(
        onTap: () => onAction(),
        child: Row(
          children: [
            avatar.isEmpty
                ? Container(
                    height: 48.0,
                    width: 48.0,
                    decoration: BoxDecoration(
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
                          height: 1,
                        ),
                      ),
                    ),
                  )
                : CircleAvatar(
                    backgroundColor: CL_SILVER_LIGHT,
                    backgroundImage: NetworkImage(avatar),
                    radius: 24.0,
                  ),
            SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      color: textColor,
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 2.0),
                  Text(
                    jobs,
                    style: TextStyle(color: CL_GREY, fontSize: 14.0),
                  ),
                  SizedBox(height: 4.0),
                  Row(
                    children: [
                      Text(
                        score.toString(),
                        style: TextStyle(
                          color: CL_GREY,
                          fontSize: 14.0,
                        ),
                      ),
                      SizedBox(width: 4.0),
                      Icon(Icons.favorite,
                          color: CL_FUCHSIA, size: 16.0),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border.all(
                  color: textColor,
                  width: 1.0,
                ),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(6.0),
              child: RotatedBox(
                quarterTurns: 2,
                child: SvgPicture.asset(
                  'assets/images/ic-chevron-back.svg',
                  colorFilter:
                      ColorFilter.mode(textColor, BlendMode.srcIn),
                  height: 16.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
