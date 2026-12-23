import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key, this.title, this.child, this.children, this.actions, this.floatingActionButton});

  final Widget? title;
  final Widget? child;
  final List<Widget>? children;
  final List<Widget>? actions;
  final Widget? floatingActionButton;

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    assert(widget.child != null || widget.children != null);
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: (widget.title != null || widget.actions != null)
          ? AppBar(
              title: widget.title,
              actions: widget.actions,
              systemOverlayStyle: switch (Theme.brightnessOf(context)) {
                Brightness.dark => const SystemUiOverlayStyle(
                  systemNavigationBarIconBrightness: Brightness.light,
                  systemNavigationBarColor: Color(0x01000000),
                  statusBarIconBrightness: Brightness.light,
                  statusBarColor: Colors.transparent,
                ),
                Brightness.light => const SystemUiOverlayStyle(
                  systemNavigationBarIconBrightness: Brightness.dark,
                  systemNavigationBarColor: Color(0x01FFFFFF),
                  statusBarIconBrightness: Brightness.dark,
                  statusBarColor: Colors.transparent,
                ),
              },
            )
          : null,
      floatingActionButton: widget.floatingActionButton,
      body:
          widget.child ??
          Scrollbar(
            controller: _controller,
            child: ListView(
              controller: _controller,
              padding: .only(bottom: MediaQuery.paddingOf(context).bottom + 16),
              children: widget.children!,
            ),
          ),
    );
  }
}
