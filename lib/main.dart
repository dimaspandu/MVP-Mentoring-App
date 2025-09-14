import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:mvp_mentoring_app/apps/intro/splash/screen.dart';
import 'package:mvp_mentoring_app/apps/orders/provider.dart';
import 'package:mvp_mentoring_app/apps/screens.dart';
import 'package:mvp_mentoring_app/src/res/constants/metas.dart';
import 'package:mvp_mentoring_app/src/res/constants/routes.dart';
import 'package:mvp_mentoring_app/src/res/values/colors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final String appDirectionRoute = MENTORING_DISCOVER;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: providerListOrders),
      ],
      child: MaterialApp(
        title: APP_NAME,
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSwatch(
            primarySwatch: Colors.blue,
            accentColor: CL_PRIMARY_COLOR, // still works via ColorScheme
          ),
          bottomSheetTheme: const BottomSheetThemeData(
            backgroundColor: Colors.transparent,
          ),
          fontFamily: 'Ubuntu',
          useMaterial3: true, // enable Material 3 modern look
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: SplashScreen(appDirectionRoute),
        onGenerateRoute: (RouteSettings settings) {
          switch (settings.name) {
            case MENTORING_SPLASH:
              return MaterialPageRoute(
                builder: (_) => SplashScreen(appDirectionRoute),
              );
            case MENTORING_DISCOVER:
              return MaterialPageRoute(
                builder: (_) => const DiscoverScreen(),
              );
            case MENTORING_BOOK:
              return MaterialPageRoute(
                builder: (_) => const BookScreen(),
              );
            case MENTORING_LIST_ORDERS:
              return MaterialPageRoute(
                builder: (_) => const ListOrdersScreen(),
              );
            case MENTORING_ORDER_DETAILS:
              return MaterialPageRoute(
                builder: (_) => const OrderDetailsScreen(),
              );
            default:
              return MaterialPageRoute(
                builder: (_) => const ErrorScreen(),
              );
          }
        },
      ),
    );
  }
}
