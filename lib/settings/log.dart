import 'package:flutter/material.dart' hide ListTile, Scrollbar;
import 'package:flutter/services.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:logger/logger.dart';
import 'package:readmore/readmore.dart';

import '../../components/components.dart';
import '../../l10n/app_localizations.dart';
import '../../utils/utils.dart';
import '../platform_api.dart';

class SettingsLogPage extends StatefulWidget {
  const SettingsLogPage({super.key});

  @override
  State<SettingsLogPage> createState() => _SettingsLogPageState();
}

class _SettingsLogPageState extends State<SettingsLogPage> {
  final _scrollController = ScrollController();
  LogLevel _logLevel = .info;
  PagingState<(int, String), Log> _state = PagingState();

  Future<void> _fetchNextPage() async {
    if (_state.isLoading) {
      return;
    }

    await Future.value();

    setState(() {
      _state = _state.copyWith(isLoading: true, error: null);
    });

    try {
      final (int, String)? key = _state.keys?.last;
      final LogPage data = await Logger.logQueryPage(30, key?.$1, key?.$2, _logLevel);

      final bool hasNextPage = !data.isEnd;

      setState(() {
        _state = _state.copyWith(
          pages: [...?_state.pages, data.data],
          keys: [...?_state.keys, (data.cursor, data.filename)],
          hasNextPage: hasNextPage,
          isLoading: false,
        );
      });
    } catch (error) {
      setState(() {
        _state = _state.copyWith(error: error, isLoading: false);
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.sizeOf(context).height;
    final AppLocalizations localizations = AppLocalizations.of(context)!;
    return SettingPage(
      title: Text(localizations.settingsItemLog),
      actions: [
        _buildLevelBadge(
          _logLevel,
          offset: const Offset(4, 4),
          child: PopupMenuButton(
            tooltip: '',
            initialValue: _logLevel,
            onSelected: (level) {
              _state = PagingState();
              _logLevel = level;
              setState(() {});
            },
            itemBuilder: (context) => LogLevel.values
                .map((level) => PopupMenuItem(value: level, child: Text(level.name.toUpperCase())))
                .toList(),
            icon: const Icon(Icons.filter_alt_outlined),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.copy),
          onPressed: () async {
            if (_state.items == null) {
              return;
            }
            await _copyToClipboard(context, _state.items!.reversed.map((el) => el.raw).join('\n'));
          },
        ),
      ],
      floatingActionButton: ListenableBuilder(
        listenable: _scrollController,
        builder: (context, _) => IconButton.filledTonal(
          icon: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            switchInCurve: Curves.easeInOut,
            switchOutCurve: Curves.easeInOut,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: ScaleTransition(scale: animation, child: child),
            ),
            child: _scrollController.offset > screenHeight
                ? const Icon(Icons.vertical_align_bottom_rounded, key: ValueKey(1))
                : const Icon(Icons.refresh_rounded, key: ValueKey(2)),
          ),
          onPressed: _scrollController.offset > screenHeight
              ? () => _scrollController.animateTo(0, duration: const Duration(milliseconds: 400), curve: Curves.easeOut)
              : () => setState(() => _state = PagingState()),
        ),
      ),
      child: Scrollbar(
        interactive: true,
        controller: _scrollController,
        child: PagedListView.separated(
          state: _state,
          reverse: true,
          shrinkWrap: true,
          padding: SettingPageTheme.of(context).contentPadding!.add(const .only(bottom: 100)),
          fetchNextPage: _fetchNextPage,
          scrollController: _scrollController,
          builderDelegate: PagedChildBuilderDelegate<Log>(
            itemBuilder: (context, item, index) => ListTile(
              dense: true,
              isThreeLine: true,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                spacing: 8,
                children: [
                  if (item.tag != null) Expanded(child: Text(item.tag!, overflow: .ellipsis)),
                  if (item.time != null) Text(item.time!.formatLog(), style: Theme.of(context).textTheme.labelSmall),
                ],
              ),
              subtitle: ReadMoreText(
                item.message,
                trimLines: 8,
                colorClickableText: Theme.of(context).colorScheme.primary,
                trimCollapsedText: localizations.tagShowMore,
                trimExpandedText: localizations.tagShowLess,
              ),
              onTap: () {},
              onLongPress: () => _copyToClipboard(context, item.raw),
              minLeadingWidth: 10,
              minTileHeight: 48,
              leading: item.level != .unknown
                  ? Padding(padding: const EdgeInsets.only(top: 4), child: _buildLevelBadge(item.level))
                  : null,
            ),
            firstPageErrorIndicatorBuilder: (_) => ErrorMessage(error: _state.error),
            newPageErrorIndicatorBuilder: (_) => ErrorMessage(error: _state.error),
            newPageProgressIndicatorBuilder: (_) => const LinearProgressIndicator(),
            firstPageProgressIndicatorBuilder: (_) =>
                const Align(alignment: .topCenter, child: LinearProgressIndicator()),
            noItemsFoundIndicatorBuilder: (_) => const NoData(),
            noMoreItemsIndicatorBuilder: (_) => Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('END', style: Theme.of(context).textTheme.labelMedium, textAlign: TextAlign.center),
            ),
          ),
          separatorBuilder: (BuildContext context, int index) => const Divider(thickness: 0.5),
        ),
      ),
    );
  }

  Widget _buildLevelBadge(LogLevel level, {Widget? child, Offset? offset}) {
    return Badge(
      label: Text(
        level.name.substring(0, 1).toUpperCase(),
        textAlign: TextAlign.center,
        style: const TextStyle(fontFamily: 'monospace'),
      ),
      offset: offset,
      textColor: Theme.of(context).colorScheme.surface,
      backgroundColor: switch (level) {
        LogLevel.error => null,
        LogLevel.warn => const Color(0xffffab32),
        LogLevel.info => Theme.of(context).colorScheme.primary,
        LogLevel.debug => Theme.of(context).colorScheme.secondary,
        LogLevel.trace => Theme.of(context).colorScheme.tertiary,
        LogLevel.unknown => Colors.transparent,
      },
      child: child,
    );
  }

  Future<void> _copyToClipboard(BuildContext context, String text) async {
    await PlatformApi.showToast(AppLocalizations.of(context)!.tipCopiedSuccessfully);
    await Clipboard.setData(ClipboardData(text: text));
  }
}
