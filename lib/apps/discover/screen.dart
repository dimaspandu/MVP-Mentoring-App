import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_svg/flutter_svg.dart';

import 'package:mvp_mentoring_app/src/res/constants/routes.dart';
import 'package:mvp_mentoring_app/src/res/values/colors.dart';
import 'package:mvp_mentoring_app/src/widgets/main.dart';
import 'package:mvp_mentoring_app/src/res/models/model_mentor.dart';

import 'provider.dart';
import '../book/provider.dart';

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});

  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle.dark
          .copyWith(statusBarColor: Colors.transparent),
    );
  }

  void _onSelectMentor(BuildContext context, ModelMentor mentor) {
    providerBook.setMentor(mentor);
    Navigator.pushNamed(context, MENTORING_BOOK);
  }

  @override
  Widget build(BuildContext context) {
    final mentors = providerDiscover.mentors;

    return Scaffold(
      backgroundColor: CL_DARK_BLUE,
      appBar: AppBar(
        backgroundColor: CL_DARK_BLUE,
        centerTitle: false,
        elevation: 0,
        leadingWidth: 60,
        leading: Padding(
          padding: const EdgeInsets.only(left: 0.0),
          child: Center(
            child: Text(
              'K',
              style: TextStyle(
                color: CL_WHITE,
                fontFamily: 'MajorMonoDisplay',
                fontSize: 40.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 0.0),
            child: InkWell(
              onTap: () =>
                  Navigator.pushNamed(context, MENTORING_LIST_ORDERS),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: kToolbarHeight - 18, // lebih tipis
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: CL_BLUE,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.0),
                      bottomLeft: Radius.circular(20.0)),
                  boxShadow: [
                    BoxShadow(
                      color: CL_BLUE.withAlpha(150),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'My Orders',
                      style: TextStyle(
                        color: CL_WHITE,
                        fontSize: 16.0, // sedikit lebih kecil
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.01,
                      ),
                    ),
                    const SizedBox(width: 6),
                    RotatedBox(
                      quarterTurns: 2,
                      child: SvgPicture.asset(
                        'assets/images/ic-chevron-back.svg',
                        colorFilter: const ColorFilter.mode(
                          CL_WHITE,
                          BlendMode.srcIn,
                        ),
                        height: 18.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BreakRow(40.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      Positioned(
                        left: 0,
                        bottom: 6,
                        child: Container(
                          height: 6,
                          width: 160,
                          decoration: BoxDecoration(
                            color: CL_BLUE
                                .withAlpha((0.3 * 255).round()),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                      Text(
                        'Discover Mentor',
                        style: TextStyle(
                          color: CL_WHITE,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              offset: Offset(0, 1),
                              blurRadius: 3,
                              color: Colors.black
                                  .withAlpha((0.3 * 255).round()),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Looking a Mentor is like finding a Partner',
                    style: TextStyle(
                      color: CL_SILVER,
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      letterSpacing: 0.5,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const BreakRow(20.0),
            ...mentors.map((mentor) => Padding(
                  padding:
                      const EdgeInsets.only(left: 20.0, bottom: 10.0),
                  child: UserCard(
                    avatar: mentor.avatar.isNotEmpty
                        ? mentor.avatar
                        : 'assets/images/default-avatar.png',
                    name: mentor.name,
                    subtitle: mentor.jobs,
                    score: mentor.score.toString(),
                    onTap: () => _onSelectMentor(context, mentor),
                    backgroundColor: CL_WHITE,
                    textColor: CL_BLACK,
                  ),
                )),
            const BreakRow(20.0),
          ],
        ),
      ),
    );
  }
}
