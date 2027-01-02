import 'package:animations/animations.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../components/components.dart';
import '../constants.dart';
import '../platform_api.dart';
import '../providers/player.dart';
import '../providers/user_config.dart';
import '../routers.dart';
import '../theme.dart';

extension NavigatorExtension on BuildContext {
  Future<T?> pushNamed<T extends Object?>(RouteName routeName, {Object? arguments}) {
    if (routeName == .external) {
      return launchUrlString(
        arguments! as String,
        mode: .inAppBrowserView,
        browserConfiguration: const BrowserConfiguration(showTitle: true),
      ).then((_) => null);
    }
    return _resolveRoute(
      this,
      routeName,
      (navigatorState) => navigatorState.pushNamed(routeName.name, arguments: arguments),
    );
  }

  Future<T?> pushReplacementNamed<T extends Object?, TO extends Object?>(
    RouteName routeName, {
    TO? result,
    Object? arguments,
  }) {
    return _resolveRoute(
      this,
      routeName,
      (navigatorState) =>
          navigatorState.pushReplacementNamed<dynamic, TO>(routeName.name, arguments: arguments, result: result),
    );
  }

  Future<T?> pushNamedAndRemoveUntil<T extends Object?>(
    RouteName routeName,
    RoutePredicate predicate, {
    Object? arguments,
  }) {
    return _resolveRoute(
      this,
      routeName,
      (navigatorState) => navigatorState.pushNamedAndRemoveUntil(routeName.name, predicate, arguments: arguments),
    );
  }
}

Future<T?> _resolveRoute<T extends Object?>(
  BuildContext context,
  RouteName routeName,
  Future<dynamic> Function(NavigatorState navigatorState) runner,
) async {
  final NavigatorState state = await getNavigatorState(context, routeName);
  if (routeName == .player) {
    await _setPreferredOrientations(true);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }
  final dynamic re = await runner(state);
  if (routeName == .player) {
    await _setPreferredOrientations(false);
    // TODO(GhostenEditor): bug when SDK < 29
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [SystemUiOverlay.top]);
    await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }
  return re as T?;
}

Future<void> _setPreferredOrientations(bool fullscreen) {
  if (PlatformApi.isAndroidPhone()) {
    return SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      if (fullscreen) DeviceOrientation.landscapeLeft,
      if (fullscreen) DeviceOrientation.landscapeRight,
    ]);
  } else {
    return Future.value();
  }
}

enum RouteName {
  home,
  tv,
  movie,
  live,
  liveEdit,
  liveDetail,
  settings,
  detailSeries,
  detailSeries2,
  detailSeason,
  detailEpisode,
  detailMovie,
  search,
  scrape,
  media,
  player,
  livePlayer,
  castPlayer,
  castSearcher,
  subtitle,
  subtitleAdd,
  setSkipTime,
  imageViewer,
  colorPicker,
  storagePicker,
  metadataSeries,
  metadataSeason,
  metadataEpisode,
  metadataMovie,
  fileRename,
  settingsStorage,
  settingsStorageAdd,
  settingsStoragePreference,
  settingsLibraryTv,
  settingsLibraryMovie,
  settingsPlay,
  settingsHistory,
  settingsDownload,
  settingsServer,
  settingsServerAdd,
  settingsDiagnostics,
  settingsLog,
  settingsOther,
  settingsPlayer,
  settingsPlayerKernel,
  settingsSync,
  settingsDns,
  settingsDnsEdit,
  settingsShortcut,
  settingsHelp,
  settingsHelpDetail,
  settingsCookie,
  settingsSponsor,
  settingsAbout,
  settingsUpdater,
  external;

  static RouteName? fromStringOrNull(String? s) {
    return RouteName.values.firstWhereOrNull((item) => item.name == s);
  }
}

enum RouteType {
  material,
  player,
  noTransition,
  fadeIn,
  modalBottomSheet,
  modalBottomSheetWithHandle,
  modalBottomSheetFull,
}

Future<NavigatorState> getNavigatorState(BuildContext context, RouteName routeName) async {
  if (kIsTV) {
    switch (routeName) {
      case .player:
      case .livePlayer:
      case .castPlayer:
      case .castSearcher:
      case .liveEdit:
      case .storagePicker:
      case .imageViewer:
      case .detailSeries:
      case .detailSeries2:
      case .detailEpisode:
      case .detailMovie:
      case .search:
      case .scrape:
      case .media:
      case .settingsDnsEdit:
      case .subtitleAdd:
      case .metadataSeries:
      case .metadataSeason:
      case .metadataEpisode:
      case .metadataMovie:
      case .fileRename:
      case .settingsStorageAdd:
      case .settingsPlay:
      case .settingsCookie:
      case .settingsServerAdd:
      case .settingsSponsor:
      case .settingsSync:
      case .settingsUpdater:
        return Navigator.of(context, rootNavigator: true);
      case .settingsHistory:
      case .settingsLibraryTv:
      case .settingsLibraryMovie:
        Scaffold.of(context).openEndDrawer();
        await WidgetsBinding.instance.endOfFrame;
        return Navigator.of(settingNavigatorKey.currentContext!);
      default:
        return Navigator.of(context);
    }
  } else {
    return switch (routeName) {
      .tv || .movie || .live || .settings => Navigator.of(context),
      _ => Navigator.of(context, rootNavigator: true),
    };
  }
}

Future<T?> navigateToSlideLeft<T extends Object?>(BuildContext context, Widget page) {
  return Navigator.of(context).push(FadeInPageRoute<T>(builder: (context) => page));
}

class PlayerPageRoute<T> extends MaterialPageRoute<T> {
  PlayerPageRoute({required super.builder, super.settings});

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final ThemeData theme = switch (context.read<PlayerConfig>().themeMode) {
      ThemeMode.system => switch (Theme.brightnessOf(context)) {
        Brightness.dark => darkTheme(),
        Brightness.light => lightTheme(),
      },
      ThemeMode.light => lightTheme(),
      ThemeMode.dark => darkTheme(),
    };
    return Theme(
      data: theme,
      child: ThemeBuilder(
        context.read<UserConfig>().themeColor,
        builder: (context) => PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeForwardsPageTransitionsBuilder(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            ),
            TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            ),
          },
        ).buildTransitions<T>(this, context, animation, ReverseAnimation(animation), child),
      ),
    );
  }
}

class NoTransitionPageRoute<T> extends PageRoute<T> {
  NoTransitionPageRoute({required this.builder, super.settings});

  final WidgetBuilder builder;

  @override
  final Color? barrierColor = null;

  @override
  final String? barrierLabel = null;

  @override
  final bool maintainState = true;
  @override
  final Duration transitionDuration = Duration.zero;

  @override
  Widget buildPage(BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation) {
    return builder(context);
  }
}

class FadeInPageRoute<T> extends MaterialPageRoute<T> {
  FadeInPageRoute({required super.builder, super.settings});

  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: SharedAxisPageTransitionsBuilder(
          transitionType: .horizontal,
          fillColor: Colors.transparent,
        ),
        TargetPlatform.windows: SharedAxisPageTransitionsBuilder(
          transitionType: .horizontal,
          fillColor: Colors.transparent,
        ),
      },
    ).buildTransitions<T>(this, context, animation, secondaryAnimation, child);
  }
}
