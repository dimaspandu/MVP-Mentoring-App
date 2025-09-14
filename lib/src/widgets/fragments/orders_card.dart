import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:mvp_mentoring_app/src/res/constants/main.dart';
import 'package:mvp_mentoring_app/src/res/types/orders.dart';
import 'package:mvp_mentoring_app/src/res/values/colors.dart';

class OrdersCard extends StatelessWidget {
  final String mentorAvatar;
  final String category;
  final String mentorName;
  final Function onAction;
  final String status;

  OrdersCard({
    this.mentorAvatar = '',
    this.category = '',
    this.mentorName = '',
    this.onAction = onGimmickEvent,
    this.status = 'placed',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
          top: 12.0), // lebih kecil dari sebelumnya
      padding: const EdgeInsets.symmetric(
          horizontal: 16.0, vertical: 14.0),
      decoration: BoxDecoration(
        color: CL_WHITE,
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
        onTap: () => onAction(),
        child: Row(
          children: [
            mentorAvatar.isEmpty
                ? Container(
                    height: 48.0,
                    width: 48.0,
                    decoration: BoxDecoration(
                      color: CL_SILVER_LIGHT,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        mentorName.isNotEmpty ? mentorName[0] : '',
                        style: TextStyle(
                          fontSize: 24.0,
                          fontWeight: FontWeight.w600,
                          height: 1,
                          color: CL_BLACK,
                        ),
                      ),
                    ),
                  )
                : CircleAvatar(
                    backgroundColor: CL_SILVER_LIGHT,
                    backgroundImage: NetworkImage(mentorAvatar),
                    radius: 24.0,
                  ),
            SizedBox(width: 12.0), // ganti VerticalDivider
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mentorName,
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: CL_BLACK,
                    ),
                  ),
                  SizedBox(height: 2.0),
                  Text(
                    category,
                    style: TextStyle(
                      fontSize: 14.0,
                      color: CL_GREY,
                    ),
                  ),
                  SizedBox(height: 4.0),
                  Text(
                    ORDER_MESSAGE[status] ?? '',
                    style: TextStyle(
                      fontSize: 13.0,
                      color: ORDER_COLOR[status] ?? CL_GREY,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(6.0),
              decoration: BoxDecoration(
                border: Border.all(
                  color: CL_PRIMARY_COLOR,
                  width: 1.0,
                ),
                shape: BoxShape.circle,
              ),
              child: RotatedBox(
                quarterTurns: 2,
                child: SvgPicture.asset(
                  'assets/images/ic-chevron-back.svg',
                  height: 16.0,
                  colorFilter: const ColorFilter.mode(
                      CL_PRIMARY_COLOR, BlendMode.srcIn),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
