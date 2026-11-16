import 'package:flutter/material.dart';

class MediaScaffold extends StatefulWidget {
  const MediaScaffold({super.key, required this.slivers, required this.backdrop});

  final ValueNotifier<String?> backdrop;
  final List<Widget> slivers;

  @override
  State<MediaScaffold> createState() => _MediaScaffoldState();
}

class _MediaScaffoldState extends State<MediaScaffold> {
  final ValueNotifier<bool> _showBlur = ValueNotifier(false);
  final _controller = ScrollController();

  @override
  void initState() {
    _controller.addListener(() {
      final double halfHeight = MediaQuery.sizeOf(context).height / 2;
      _showBlur.value = _controller.offset > halfHeight;
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      controller: _controller,
      slivers: [
        ...widget.slivers,
        const SliverSafeArea(
          top: false,
          sliver: SliverToBoxAdapter(child: Focus(child: SizedBox())),
        ),
      ],
    );
  }
}
