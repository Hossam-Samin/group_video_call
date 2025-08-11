import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:task_webrtc_guitara/features/join_video_call_room/presentation/view/screens/join_video_call_screen.dart';
import 'package:task_webrtc_guitara/routing/routes.dart';

class CustomRouter {
  static final rootNavigatorKey = GlobalKey<NavigatorState>();
  static final GoRouter _router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: joinvideoCallRoomScreen.name,
    routes: _routes,
  );

  ///
  static GoRouter get router => _router;
  static final List<GoRoute> _routes = [
    joinvideoCallRoomScreen,
   
  ];

  static final joinvideoCallRoomScreen = GoRoute(
    path: Routes.joinvideoCallRoomScreen.path,
    name: Routes.joinvideoCallRoomScreen.name,
    builder: (context, state) {
      //  var details = state.extra as Map<String, dynamic>;
      return JoinVideoCallScreen(
        // roomId: details['roomId'],
      );
    },
  );

  
}

class RouterTransitions {
  static CustomTransitionPage getFadeTransitionPage({
    required BuildContext context,
    required GoRouterState state,
    required Widget child,
  }) => CustomTransitionPage(
    // transitionDuration: Duration(seconds: 3)
    child: child,
    key: state.pageKey,
    transitionsBuilder:
        (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
  );

  static CustomTransitionPage getSlideTransitionPage({
    required BuildContext context,
    required GoRouterState state,
    required Widget child,
  }) => CustomTransitionPage(
    child: child,
    key: state.pageKey,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const offsetBegin = Offset(1.0, 0.0);
      const offsetEnd = Offset.zero;

      var slideAnimation = Tween<Offset>(
        begin: offsetBegin,
        end: offsetEnd,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeInOut));

      return SlideTransition(position: slideAnimation, child: child);
    },
  );
}
