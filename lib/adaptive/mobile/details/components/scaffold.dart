import 'package:flutter/material.dart' hide Scrollbar;

import '../../../../components/components.dart';
import '../../../../menus/abstract.dart';
import '../../../../utils/utils.dart';
import 'background.dart';

class DetailScaffold extends StatefulWidget {
  const DetailScaffold({
    super.key,
    this.scrollController,
    this.imageUrl,
    this.themeColor,
    required this.menus,
    required this.slivers,
    required this.onRefresh,
  });

  final int? themeColor;
  final List<Widget> slivers;
  final Menu menus;
  final String? imageUrl;
  final ScrollController? scrollController;
  final RefreshCallback onRefresh;

  @override
  State<DetailScaffold> createState() => _DetailScaffoldState();
}

class _DetailScaffoldState extends State<DetailScaffold> {
  late final ScrollController _scrollController = widget.scrollController ?? ScrollController();
  final ValueNotifier<double> _bgOffset = ValueNotifier(0.0);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _scrollController.addListener(() {
      if (_scrollController.hasClients) {
        _bgOffset.value = _scrollController.offset;
      }
    });
  }

  @override
  void dispose() {
    if (widget.scrollController != null) {
      _scrollController.dispose();
    }
    _bgOffset.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ThemeBuilder(
      widget.themeColor,
      builder: (context) {
        final Color backgroundColor = Theme.of(context).colorScheme.surfaceDim;
        return RefreshIndicator(
          onRefresh: widget.onRefresh,
          child: Scaffold(
            extendBodyBehindAppBar: true,
            backgroundColor: backgroundColor,
            appBar: AppBar(
              forceMaterialTransparency: true,
              actions: [
                EndDrawerButton(onPressed: () => context.showContextMenu(widget.menus.buildSettingItems(context))),
              ],
            ),
            body: Stack(
              children: [
                if (widget.imageUrl != null)
                  Positioned(
                    left: 0,
                    right: 0,
                    child: SizedBox(
                      height: 400,
                      child: ValueListenableBuilder(
                        valueListenable: _bgOffset,
                        builder: (context, value, _) => DetailBackground(
                          backgroundColor: backgroundColor,
                          imageUrl: widget.imageUrl!,
                          offsetY: value,
                          height: 400,
                        ),
                      ),
                    ),
                  ),
                Scrollbar(
                  controller: _scrollController,
                  child: CustomScrollView(controller: _scrollController, slivers: [...widget.slivers]),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
