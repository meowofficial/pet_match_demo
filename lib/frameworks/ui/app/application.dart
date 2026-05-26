import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';

import '../../../injection_container.dart';
import '../../../interface_adapters/presentation/app/application/application_cubit.dart';
import '../core/theme/app_styles.dart';
import '../intro_screen/intro_screen.dart';

class Application extends StatefulWidget {
  const Application({
    super.key,
  });

  @override
  State<Application> createState() => _ApplicationState();
}

class _ApplicationState extends State<Application> implements ApplicationCubitObserver {
  late final ApplicationCubit _applicationCubit;

  @override
  void initState() {
    super.initState();

    _applicationCubit = ApplicationCubit(
      handleAppLaunch: di(),
      initializeAppInitializationFlowStore: di(),
      readAppInitializationFlowState: di(),
      watchAppInitializationFlowNotification: di(),
    );

    _applicationCubit.addObserver(this);

    _applicationCubit.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ApplicationCubit, ApplicationCubitState>(
      bloc: _applicationCubit,
      builder: (context, state) {
        if (!state.initialized) {
          return const SizedBox.shrink();
        }

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          builder: (context, child) {
            const textHeightBehavior = TextHeightBehavior(
              applyHeightToFirstAscent: false,
              applyHeightToLastDescent: false,
            );

            const fontFamily = AppStyles.fontFamily;

            return MediaQuery.withNoTextScaling(
              child: NotificationListener<OverscrollIndicatorNotification>(
                onNotification: (overscroll) {
                  overscroll.disallowIndicator();
                  return false;
                },
                child: DefaultTextStyle(
                  textHeightBehavior: textHeightBehavior,
                  style: const TextStyle(
                    fontFamily: fontFamily,
                  ),
                  child: DefaultTextHeightBehavior(
                    textHeightBehavior: textHeightBehavior,
                    child: Theme(
                      data: ThemeData(
                        fontFamily: fontFamily,
                        pageTransitionsTheme: const PageTransitionsTheme(
                          builders: {
                            .android: CupertinoPageTransitionsBuilder(),
                            .iOS: CupertinoPageTransitionsBuilder(),
                            .macOS: CupertinoPageTransitionsBuilder(),
                          },
                        ),
                      ),
                      child: Material(
                        child: child,
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
          home: const IntroScreen(),
        );
      },
    );
  }

  @override
  void hideNativeSplashScreen() {
    FlutterNativeSplash.remove();
  }

  @override
  void dispose() {
    _applicationCubit.removeObserver(this);

    _applicationCubit.close();

    super.dispose();
  }
}
