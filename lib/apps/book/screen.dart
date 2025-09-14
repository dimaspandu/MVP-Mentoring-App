import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_svg/flutter_svg.dart';

import 'package:intl/intl.dart';

import 'package:mvp_mentoring_app/src/classes/store.dart';
import 'package:mvp_mentoring_app/src/res/constants/routes.dart';
import 'package:mvp_mentoring_app/src/res/values/colors.dart';
import 'package:mvp_mentoring_app/src/widgets/main.dart';

import 'provider.dart';
import '../orders/provider.dart';

class BookScreen extends StatelessWidget {
  const BookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.dark
          .copyWith(statusBarColor: Colors.transparent),
    );

    return Scaffold(
      backgroundColor: CL_DARK_BLUE,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: InkWell(
          onTap: () => Navigator.pop(context),
          child: Center(
            child: SvgPicture.asset(
              'assets/images/ic-chevron-back.svg',
              colorFilter:
                  const ColorFilter.mode(CL_WHITE, BlendMode.srcIn),
              height: 26.0,
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              BreakRow(20.0),
              MiniProfile(),
              BreakRow(30.0),
              Campaign(),
              BreakRow(30.0),
              Forms(),
            ],
          ),
        ),
      ),
      bottomSheet: Container(
        height: 86.0,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        decoration: BoxDecoration(
          color: CL_WHITE.withAlpha(40),
          boxShadow: const [
            BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.1),
              blurRadius: 0,
              offset: Offset.zero,
              spreadRadius: 1.0,
            ),
          ],
        ),
        child: Center(
          child: MaterialButton(
            minWidth: double.infinity,
            color: CL_BLUE,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50.0)),
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 18.0),
            onPressed: () async {
              providerListOrders.setOrders({
                'category': providerBook.mentor.category,
                'mentorExp': providerBook.mentor.exp,
                'mentorName': providerBook.mentor.name,
                'mentorHeadline': providerBook.mentor.headline,
                'mentorJobs': providerBook.mentor.jobs,
                'mentorScore': providerBook.mentor.score,
                'mentorAvatar': providerBook.mentor.avatar,
                'mentorFeedback': '',
                'status': 'placed',
                'dueDate': DateTime.now()
                    .add(const Duration(days: 1))
                    .toString(),
                'totalPrice': await store.get('totalPrice'),
              });
              Navigator.pushNamedAndRemoveUntil(
                  context, MENTORING_DISCOVER, (route) => false);
              Navigator.pushNamed(context, MENTORING_LIST_ORDERS);
            },
            child: const Text(
              'Book Now',
              style: TextStyle(
                color: CL_WHITE,
                fontSize: 18.0,
                fontWeight: FontWeight.w500,
                letterSpacing: 0.03,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MiniProfile extends StatelessWidget {
  const MiniProfile({super.key});

  @override
  Widget build(BuildContext context) {
    final mentor = providerBook.mentor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        mentor.avatar.isEmpty
            ? Container(
                height: 120,
                width: 120,
                decoration: const BoxDecoration(
                  color: CL_SILVER_LIGHT,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    mentor.name[0],
                    style: const TextStyle(
                      fontSize: 70.0,
                      fontWeight: FontWeight.w600,
                      height: 1,
                    ),
                  ),
                ),
              )
            : CircleAvatar(
                radius: 60,
                backgroundColor: CL_SILVER_LIGHT,
                backgroundImage: NetworkImage(mentor.avatar),
              ),
        const BreakRow(20.0),
        Text(
          mentor.name,
          style: const TextStyle(
            color: CL_WHITE,
            fontSize: 26.0,
            fontWeight: FontWeight.w600,
          ),
        ),
        const BreakRow(10.0),
        Text(
          '${mentor.jobs}\n${mentor.headline}',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: CL_SILVER,
            fontSize: 16.0,
            height: 1.5,
          ),
        ),
        const BreakRow(12.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${mentor.score}',
                style: const TextStyle(
                    color: CL_SILVER_LIGHT, fontSize: 16.0)),
            const SizedBox(width: 6),
            const Icon(Icons.favorite, size: 17.0, color: CL_FUCHSIA),
            const SizedBox(width: 8),
            const Text('-', style: TextStyle(color: CL_SILVER)),
            const SizedBox(width: 8),
            Text('${mentor.exp}x Teaching',
                style: const TextStyle(color: CL_ORANGE)),
          ],
        )
      ],
    );
  }
}

class Campaign extends StatelessWidget {
  const Campaign({super.key});

  @override
  Widget build(BuildContext context) {
    final mentor = providerBook.mentor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(
            color: Color.fromRGBO(255, 255, 255, 0.1), thickness: 1),
        const BreakRow(20.0),
        RichText(
          text: TextSpan(
            style: const TextStyle(
              color: CL_SILVER,
              fontFamily: 'Ubuntu',
              fontSize: 16.0,
              height: 1.6,
            ),
            children: [
              const TextSpan(text: 'Interested to learn about '),
              TextSpan(
                text: mentor.category,
                style: const TextStyle(
                    color: CL_BLUE, fontWeight: FontWeight.w500),
              ),
              const TextSpan(text: ' with '),
              TextSpan(
                text: mentor.name,
                style: const TextStyle(
                    color: CL_FUCHSIA, fontWeight: FontWeight.w500),
              ),
              const TextSpan(
                  text:
                      '? Let’s book now! Get a private class via video call and receive exclusive learning materials.'),
            ],
          ),
        ),
      ],
    );
  }
}

class Forms extends StatefulWidget {
  const Forms({super.key});

  @override
  State<Forms> createState() => _FormsState();
}

class _FormsState extends State<Forms> {
  final formatCurrency = NumberFormat.simpleCurrency(locale: 'id_ID');
  final random = Random();
  int _sessions = 1;

  void _setSlot(String actionType) {
    setState(() {
      if (actionType == 'increment' && _sessions < 12) {
        _sessions++;
      } else if (actionType == 'decrement' && _sessions > 1) {
        _sessions--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = (50000 * _sessions) + random.nextInt(100);
    store.set('totalPrice', totalPrice);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Sessions',
            style: TextStyle(
                color: CL_WHITE,
                fontSize: 20.0,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        const Text('How many class sessions do you want?',
            style: TextStyle(
                color: CL_SILVER, fontSize: 16.0, height: 1.4)),
        const BreakRow(20.0),
        Row(
          children: [
            _buildSessionButton('-', () => _setSlot('decrement'),
                color: CL_BLUE_LIGHT, textColor: CL_BLUE),
            _buildSessionCounter(),
            _buildSessionButton('+', () => _setSlot('increment'),
                color: CL_BLUE, textColor: CL_WHITE),
          ],
        ),
        const BreakRow(30.0),
        const Text('Summary',
            style: TextStyle(
                color: CL_WHITE,
                fontSize: 20.0,
                fontWeight: FontWeight.w600)),
        const BreakRow(20.0),
        _buildSummaryRow('Sessions Slot', '$_sessions'),
        const BreakRow(12.0),
        _buildSummaryRow('Price/Session', 'Rp50.000,-'),
        const BreakRow(12.0),
        _buildSummaryRow('Total', formatCurrency.format(totalPrice),
            isBold: true, textColor: CL_WHITE),
        const BreakRow(96.0),
      ],
    );
  }

  Widget _buildSessionButton(String label, VoidCallback onTap,
      {required Color color, required Color textColor}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(8)),
        child: Center(
          child: Text(label,
              style: TextStyle(
                color: textColor,
                fontSize: 30,
                fontWeight: FontWeight.w600,
              )),
        ),
      ),
    );
  }

  Widget _buildSessionCounter() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: CL_SILVER_LIGHT,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(
          '$_sessions',
          style: const TextStyle(
              fontSize: 24, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value,
      {bool isBold = false, Color textColor = CL_SILVER_LIGHT}) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, right: 4.0),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: TextStyle(color: CL_SILVER, fontSize: 16.0)),
          ),
          Text(value,
              style: TextStyle(
                color: textColor,
                fontSize: isBold ? 20 : 16,
                fontWeight:
                    isBold ? FontWeight.w600 : FontWeight.normal,
              )),
        ],
      ),
    );
  }
}
