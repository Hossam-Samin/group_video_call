import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_webrtc_guitara/core/config/di.dart' as di;
import 'package:task_webrtc_guitara/core/helpers/bloc_observer.dart';
import 'package:task_webrtc_guitara/generated/l10n.dart';
import 'package:task_webrtc_guitara/routing/router.dart';
import 'core/helpers/shared_prefrences_helper.dart';
import 'core/services/video_stream_service.dart';

void main()async {
   WidgetsFlutterBinding.ensureInitialized();
   await di.init();
   Bloc.observer = MyBlocObserver();
    await SharedPreferencesHelper.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          routerConfig: CustomRouter.router,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: "noto_san",
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          localizationsDelegates: [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: [const Locale('en'), const Locale('ar')],
          locale: const Locale('ar'),
        );
      },
    );
  }
}