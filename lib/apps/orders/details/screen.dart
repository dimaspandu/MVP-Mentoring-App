import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import 'package:mvp_mentoring_app/src/res/extensions/strings.dart';
import 'package:mvp_mentoring_app/src/res/types/orders.dart';
import 'package:mvp_mentoring_app/src/res/values/colors.dart';
import 'package:mvp_mentoring_app/src/widgets/elements/break_row.dart';

import 'package:provider/provider.dart';

import '../provider.dart';

class OrderDetailsScreen extends StatelessWidget {
  const OrderDetailsScreen({super.key});

  static final NumberFormat formatCurrency =
      NumberFormat.simpleCurrency(locale: 'id_ID');

  @override
  Widget build(BuildContext context) {
    final providerListOrdersHook =
        Provider.of<ProviderListOrders>(context, listen: true);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: CL_DARK_BLUE,
        centerTitle: true,
        elevation: 6,
        shadowColor: const Color.fromRGBO(0, 0, 0, 0.25),
        leading: InkWell(
          child: Center(
            child: SvgPicture.asset(
              'assets/images/ic-chevron-back.svg',
              colorFilter:
                  const ColorFilter.mode(CL_WHITE, BlendMode.srcIn),
              fit: BoxFit.fill,
              height: 26.0,
            ),
          ),
          onTap: () => Navigator.pop(context),
        ),
        title: const Text(
          'Order Details',
          style: TextStyle(
            color: CL_WHITE,
            fontWeight: FontWeight.bold,
            fontSize: 22,
            letterSpacing: 0.05,
          ),
        ),
      ),
      backgroundColor: CL_DARK_BLUE,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const BreakRow(20.0),
            const _Leading(),
            const BreakRow(20.0),
            if (providerListOrdersHook
                        .orders[providerListOrdersHook.viewedIndex]
                    ['status'] ==
                'paid') ...[
              const _NotesCard(),
              const BreakRow(20.0),
            ],
            const _SummaryCard(),
            BreakRow(
              providerListOrdersHook.orders[providerListOrdersHook
                          .viewedIndex]['status'] ==
                      'placed'
                  ? 96.0
                  : 30.0,
            ),
          ],
        ),
      ),
      bottomSheet: providerListOrdersHook
                      .orders[providerListOrdersHook.viewedIndex]
                  ['status'] ==
              'placed'
          ? Container(
              height: 86.0,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              decoration: BoxDecoration(
                color: CL_WHITE.withAlpha(40),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromRGBO(0, 0, 0, 0.1),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ORDER_COLOR[
                        providerListOrdersHook.orders[
                                providerListOrdersHook.viewedIndex]
                            ['status']]!,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                    padding:
                        const EdgeInsets.symmetric(vertical: 18.0),
                    elevation: 6,
                    shadowColor: const Color.fromRGBO(0, 0, 0, 0.15),
                    minimumSize:
                        Size(MediaQuery.of(context).size.width, 56),
                  ),
                  onPressed: () async {
                    providerListOrdersHook.setOrdersStatus('paid');
                  },
                  child: Text(
                    providerListOrdersHook.orders[
                                providerListOrdersHook
                                    .viewedIndex]['status'] ==
                            'placed'
                        ? 'Proceed Payment'
                        : 'Join Classroom',
                    style: const TextStyle(
                      color: CL_WHITE,
                      fontSize: 20.0,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.03,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
            )
          : const SizedBox.shrink(),
    );
  }
}

class _Leading extends StatelessWidget {
  const _Leading();

  @override
  Widget build(BuildContext context) {
    final providerListOrdersHook =
        Provider.of<ProviderListOrders>(context, listen: true);

    final order = providerListOrdersHook
        .orders[providerListOrdersHook.viewedIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        order['mentorAvatar'].isEmpty
            ? Container(
                height: 120.0,
                width: 120.0,
                decoration: BoxDecoration(
                  color: CL_WHITE,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromRGBO(0, 0, 0, 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    order['mentorName'][0],
                    style: const TextStyle(
                      fontSize: 70.0,
                      fontWeight: FontWeight.w700,
                      height: 1,
                      letterSpacing: 0.05,
                      color: CL_DARK_BLUE,
                    ),
                  ),
                ),
              )
            : CircleAvatar(
                radius: 60.0,
                backgroundColor: CL_WHITE,
                backgroundImage: NetworkImage(order['mentorAvatar']),
                // Adding shadow effect to avatar
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color.fromRGBO(0, 0, 0, 0.12),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                ),
              ),
        const BreakRow(40.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 12.0,
              width: 12.0,
              decoration: BoxDecoration(
                color: ORDER_COLOR[order['status']]!,
                shape: BoxShape.circle,
                border: Border.all(color: CL_WHITE, width: 2),
                boxShadow: [
                  BoxShadow(
                    color:
                        ORDER_COLOR[order['status']]!.withAlpha(60),
                    blurRadius: 6,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              ORDER_MESSAGE[order['status']]!.capitalizeFirstofEach,
              style: const TextStyle(
                color: CL_WHITE,
                fontSize: 22.0,
                fontWeight: FontWeight.bold,
                height: 1.4,
                letterSpacing: 0.05,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        const BreakRow(10.0),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Text(
            ORDER_CAPTION[order['status']]!,
            style: const TextStyle(
              color: CL_SILVER,
              fontSize: 16.0,
              height: 1.6,
              letterSpacing: 0.02,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class _NotesCard extends StatelessWidget {
  const _NotesCard();

  @override
  Widget build(BuildContext context) {
    final providerListOrdersHook =
        Provider.of<ProviderListOrders>(context, listen: true);

    final order = providerListOrdersHook
        .orders[providerListOrdersHook.viewedIndex];
    final url =
        'https://mvp-mentoring-app.netlify.app/classroom/ku8b2-${order['category'].toLowerCase().split(' ').join('-')}-${order['mentorName'].toLowerCase().split(' ').join('-')}';

    return Card(
      color: CL_WHITE,
      elevation: 6,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 6),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Meet Url',
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.03,
                    ),
                  ),
                ),
                if (providerListOrdersHook.copiedTextVisible)
                  const Text(
                    'Copied!',
                    style: TextStyle(
                      color: CL_ORANGE,
                      fontSize: 14.0,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.02,
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 6, 24, 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    url,
                    style: const TextStyle(
                      color: CL_BLACK,
                      fontSize: 15.0,
                      fontStyle: FontStyle.italic,
                      height: 1.45,
                      letterSpacing: 0.02,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                InkWell(
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: url));
                    providerListOrdersHook.setCopiedTextVisible(true);
                  },
                  child: const Icon(Icons.copy_rounded,
                      color: CL_GREY, size: 24.0),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  static final NumberFormat formatCurrency =
      NumberFormat.simpleCurrency(locale: 'id_ID');

  @override
  Widget build(BuildContext context) {
    final providerListOrdersHook =
        Provider.of<ProviderListOrders>(context, listen: true);

    final order = providerListOrdersHook
        .orders[providerListOrdersHook.viewedIndex];

    return Card(
      color: CL_WHITE,
      elevation: 6,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.all(24.0),
            child: Text(
              'Summary',
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.03,
              ),
            ),
          ),
          _SummaryRow(
            label: 'Mentor',
            value: order['mentorName'],
            bold: true,
          ),
          _SummaryRow(
            label: 'Category',
            value: order['category'],
          ),
          _SummaryRow(
            label: 'Total Price',
            value:
                formatCurrency.format(order['totalPrice']).toString(),
            bold: true,
          ),
          _SummaryRow(
            label: 'Status',
            value:
                ORDER_MESSAGE[order['status']]!.capitalizeFirstofEach,
            valueColor: ORDER_COLOR[order['status']]!,
            bold: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool bold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: label == 'Mentor' || label == 'Total Price'
          ? CL_SILVER_LIGHT
          : Colors.transparent,
      padding: const EdgeInsets.symmetric(
          horizontal: 24.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: const TextStyle(
                fontSize: 16.0,
                letterSpacing: 0.02,
                fontWeight: FontWeight.w500,
              )),
          Text(
            value,
            style: TextStyle(
              fontSize: 16.0,
              fontWeight: bold ? FontWeight.w600 : FontWeight.normal,
              letterSpacing: 0.02,
              color: valueColor,
            ),
          ),
        ],
      ),
    );
  }
}
