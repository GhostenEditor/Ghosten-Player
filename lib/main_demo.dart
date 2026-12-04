import 'dart:js_interop';
import 'dart:math';
import 'dart:ui';
import 'dart:ui_web';

import 'package:api/api.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'client.dart';
import 'constants.dart';
import 'platform_api.dart';
import 'providers/function.dart';
import 'providers/player.dart';
import 'providers/shortcut_tv.dart';
import 'providers/user_config.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Api.initialized(Client());
  PlatformApi.deviceType = DeviceType.other;
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  final userConfig = UserConfig(prefs);
  final shortcutTV = ShortcutTV(prefs);
  final playerConfig = PlayerConfig(prefs);
  final functionConfig = FunctionConfig();
  runWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => userConfig),
        ChangeNotifierProvider(create: (_) => shortcutTV),
        ChangeNotifierProvider(create: (_) => playerConfig),
        ChangeNotifierProvider(create: (_) => functionConfig),
      ],
      child: MultiViewApp(
        viewBuilder: (BuildContext context) {
          final int viewId = View.of(context).viewId;
          final index = views.getInitialData(viewId)! as JSNumber;
          kIsTV = index == 2;
          return index != 2
              ? Directionality(
                  textDirection: TextDirection.ltr,
                  child: Stack(
                    children: [
                      MainApp(key: ValueKey(kIsTV), initialized: true),
                      IgnorePointer(
                        child: MaterialApp(
                          debugShowCheckedModeBanner: false,
                          darkTheme: ThemeData.dark(),
                          themeMode: context.watch<UserConfig>().themeMode,
                          home: const StatusBar(),
                        ),
                      ),
                    ],
                  ),
                )
              : MainApp(key: ValueKey(kIsTV), initialized: true);
        },
      ),
    ),
  );
}

class MultiViewApp extends StatefulWidget {
  const MultiViewApp({super.key, required this.viewBuilder});

  final WidgetBuilder viewBuilder;

  @override
  State<MultiViewApp> createState() => _MultiViewAppState();
}

class _MultiViewAppState extends State<MultiViewApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _updateViews();
  }

  @override
  void didUpdateWidget(MultiViewApp oldWidget) {
    super.didUpdateWidget(oldWidget);
    _views.clear();
    _updateViews();
  }

  @override
  void didChangeMetrics() {
    _updateViews();
  }

  Map<Object, Widget> _views = <Object, Widget>{};

  void _updateViews() {
    final newViews = <Object, Widget>{};
    for (final FlutterView view in WidgetsBinding.instance.platformDispatcher.views) {
      final Widget viewWidget = _views[view.viewId] ?? _createViewWidget(view);
      newViews[view.viewId] = viewWidget;
    }
    setState(() {
      _views = newViews;
    });
  }

  Widget _createViewWidget(FlutterView view) {
    return View(
      view: view,
      child: Builder(builder: widget.viewBuilder),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ViewCollection(views: _views.values.toList(growable: false));
  }
}

class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
          child: IconTheme(
            data: IconThemeData(
              size: 18,
              color: switch (Theme.of(context).brightness) {
                Brightness.dark => Colors.white,
                Brightness.light => Colors.black,
              },
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: Row(
                spacing: 4,
                children: [
                  const SizedBox(),
                  DefaultTextStyle(
                    style: Theme.of(context).textTheme.labelLarge!.copyWith(fontWeight: FontWeight.bold),
                    child: StreamBuilder(
                      initialData: formatDate(DateTime.now(), [HH, ':', nn]),
                      stream: Stream.periodic(const Duration(seconds: 10))
                          .map((_) => formatDate(DateTime.now(), [HH, ':', nn]))
                          .distinct(),
                      builder: (context, snapshot) => Text(snapshot.requireData),
                    ),
                  ),
                  const SizedBox(),
                  const Icon(Icons.near_me_rounded, size: 16),
                  const Spacer(),
                  const Icon(Icons.signal_cellular_alt),
                  const Icon(Icons.five_g_rounded),
                  const Icon(Icons.wifi_rounded),
                  Transform.rotate(angle: pi / 2, child: const Icon(Icons.battery_6_bar_rounded, size: 24)),
                ],
              ),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: switch (Theme.of(context).brightness) {
              Brightness.dark => Colors.white,
              Brightness.light => Colors.black,
            },
            borderRadius: const BorderRadius.all(Radius.circular(2)),
          ),
          width: 100,
          height: 4,
        ),
      ],
    );
  }
}
