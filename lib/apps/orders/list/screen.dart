import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';

import 'package:mvp_mentoring_app/src/res/constants/routes.dart';
import 'package:mvp_mentoring_app/src/res/types/orders.dart';
import 'package:mvp_mentoring_app/src/res/values/colors.dart';
import 'package:mvp_mentoring_app/src/widgets/main.dart';

import 'package:provider/provider.dart';

import '../provider.dart';

class ListOrdersScreen extends StatelessWidget {
  const ListOrdersScreen({super.key});

  _onSelectOrder(BuildContext context, int orderViewedIndex) {
    Provider.of<ProviderListOrders>(context, listen: false)
        .setOrdersViewed(orderViewedIndex);

    Navigator.pushNamed(context, MENTORING_ORDER_DETAILS);
  }

  @override
  Widget build(BuildContext context) {
    final _orders =
        Provider.of<ProviderListOrders>(context, listen: true).orders;
    final _paddingSide =
        const EdgeInsets.only(left: 20.0, right: 20.0);

    return Scaffold(
        backgroundColor: CL_DARK_BLUE,
        appBar: AppBar(
            backgroundColor: Colors.transparent,
            centerTitle: true,
            elevation: 0,
            leading: InkWell(
                child: Center(
                    child: SvgPicture.asset(
                        'assets/images/ic-chevron-back.svg',
                        colorFilter: const ColorFilter.mode(
                            CL_WHITE, BlendMode.srcIn),
                        height: 24.0)),
                onTap: () => Navigator.pop(context))),
        body: SingleChildScrollView(
            child: Column(children: [
          BreakRow(20.0),
          Padding(
              child: Row(children: [
                Text('Orders',
                    style: TextStyle(
                        color: CL_WHITE,
                        fontSize: 24.0,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.01)),
                VerticalDivider(
                    color: Colors.transparent, width: 4.0),
                Icon(Icons.run_circle, color: CL_WHITE, size: 24.0)
              ]),
              padding: _paddingSide),
          BreakRow(20.0),
          _orders.length == 0
              ? Container(
                  margin: const EdgeInsets.all(20.0),
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: CL_GREEN_LIGHT,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'You don\'t have an order yet...',
                        style: TextStyle(
                          fontSize: 18.0,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w500,
                          color: CL_BLACK,
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.pushReplacementNamed(
                            context, MENTORING_DISCOVER),
                        child: const Text(
                          'Let\'s Find Mentor Now!',
                          style: TextStyle(
                            color: CL_BLACK,
                            decoration: TextDecoration.underline,
                            fontSize: 16.0,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              : Column(
                  children: _orders.map<Widget>((order) {
                    return Padding(
                      padding: const EdgeInsets.only(
                          left: 20.0, bottom: 10.0),
                      child: UserCard(
                        avatar: order['mentorAvatar']
                                .toString()
                                .isNotEmpty
                            ? order['mentorAvatar'].toString()
                            : 'assets/images/default-avatar.png',
                        name: order['mentorName'].toString(),
                        subtitle: order['category'].toString(),
                        statusWidget: Text(
                          ORDER_MESSAGE[order['status']] ?? 'Unknown',
                          style: TextStyle(
                              color: ORDER_COLOR[order['status']] ??
                                  CL_GREY,
                              fontSize: 14.0,
                              fontStyle: FontStyle.italic),
                        ),
                        onTap: () => _onSelectOrder(
                            context, _orders.indexOf(order)),
                        backgroundColor: CL_WHITE,
                        textColor: CL_BLACK,
                      ),
                    );
                  }).toList(),
                ),
          BreakRow(20.0)
        ], crossAxisAlignment: CrossAxisAlignment.start)));
  }
}
