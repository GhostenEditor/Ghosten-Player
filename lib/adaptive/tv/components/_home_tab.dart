import 'package:flutter/material.dart';

import '../../../previews/previews.dart';

class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key, required this.tabs, required this.onTabChange, this.activeIndex});

  final List<String> tabs;
  final ValueChanged<int> onTabChange;
  final int? activeIndex;

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> {
  double _lineWidth = 0;
  double _lineOffset = 0;
  late int _active = widget.activeIndex ?? 0;
  late final List<GlobalKey> _tabKeys = List.generate(widget.tabs.length, (_) => GlobalKey());

  @override
  void didUpdateWidget(covariant HomeTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.activeIndex != _active && widget.activeIndex != null) {
      _active = widget.activeIndex!;
      setState(() {});
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    Future.delayed(const Duration(milliseconds: 10)).then(
      (_) => setState(() {
        _updateActiveLine(_tabKeys[_active].currentContext!);
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color color = switch (Theme.of(context).brightness) {
      Brightness.dark => Colors.white,
      Brightness.light => Colors.black,
    };
    return RepaintBoundary(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 3,
        children: [
          const SizedBox(),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 8,
            children: widget.tabs.indexed
                .map(
                  (tab) => TextButton(
                    key: _tabKeys[tab.$1],
                    autofocus: true,
                    onPressed: () {
                      _active = tab.$1;
                      widget.onTabChange(_active);
                      _updateActiveLine(_tabKeys[_active].currentContext!);
                      setState(() {});
                    },
                    style: ButtonStyle(
                      shape: const WidgetStatePropertyAll(
                        RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(4))),
                      ),
                      padding: const WidgetStatePropertyAll(.symmetric(horizontal: 8, vertical: 4)),
                      tapTargetSize: .shrinkWrap,
                      backgroundColor: WidgetStateProperty.fromMap({
                        WidgetState.focused: Theme.of(context).colorScheme.surface,
                      }),
                      minimumSize: const WidgetStatePropertyAll(.zero),
                      side: WidgetStateProperty.fromMap({
                        WidgetState.focused: BorderSide(
                          width: 3,
                          color: Theme.of(context).colorScheme.outline,
                          strokeAlign: 2.5,
                        ),
                      }),
                    ),
                    child: Text(
                      tab.$2,
                      style: Theme.of(context).textTheme.titleMedium!
                          .copyWith(color: tab.$1 == _active ? null : Colors.grey),
                    ),
                  ),
                )
                .toList(),
          ),
          if (_lineWidth > 0)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              width: _lineWidth,
              height: 2,
              margin: EdgeInsets.only(left: _lineOffset),
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(2), topRight: Radius.circular(2)),
              ),
            ),
        ],
      ),
    );
  }

  void _updateActiveLine(BuildContext context) {
    final box = context.findRenderObject()! as RenderBox;
    final Offset offset = box.globalToLocal(Offset.zero, ancestor: box.parent);
    _lineWidth = box.size.width - 24;
    _lineOffset = -offset.dx + 12;
  }
}

@AppPreview(group: 'Home Tabs (TV)', size: Size.fromWidth(300))
Widget homeAppbarPreview() {
  return HomeTabs(tabs: const ['TV', 'Movie', 'Live'], onTabChange: (value) {});
}
