import 'dart:async';

import 'package:api/api.dart';
import 'package:flutter/material.dart';

import '../theme.dart';

enum _SnackStatus { done, error, idle, loading }

class EventSnackBar extends StatefulWidget {
  const EventSnackBar({super.key, required this.stream});

  final Stream<ScheduleTaskEventData> stream;

  @override
  State<EventSnackBar> createState() => _EventSnackBarState();
}

class _EventSnackBarState extends State<EventSnackBar> {
  ScheduleTaskEventData? _data;

  StreamSubscription<void>? _subscription;

  @override
  void initState() {
    super.initState();
    _subscription = widget.stream.listen((data) {
      _data = data;
      setState(() {});
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: switch (Theme.brightnessOf(context)) {
        Brightness.dark => lightTheme(),
        Brightness.light => darkTheme(),
      },
      child: Builder(
        builder: (context) {
          late _SnackStatus status;
          Widget? title;
          Widget? content;
          final ScheduleTaskEventData? data = _data;
          if (data != null) {
            switch (data.type) {
              case ScheduleTaskEventType.syncLibrary:
                final d = LibrarySyncEventData.fromJson(data.data);
                switch (data.subType) {
                  case ScheduleTaskEventStatus.idle:
                    status = _SnackStatus.idle;
                    title = const Text('媒体库同步开始');
                  case ScheduleTaskEventStatus.update:
                    status = _SnackStatus.loading;
                    title = const Text('媒体库同步中');
                    content = Text('已同步 ${d.count} 个文件');
                  case ScheduleTaskEventStatus.done:
                    status = _SnackStatus.done;
                    title = const Text('媒体库同步完成');
                    content = Text('已同步 ${d.count} 个文件');
                  case ScheduleTaskEventStatus.error:
                    status = _SnackStatus.error;
                    title = const Text('媒体库同步失败');
                    content = Text('已同步 ${d.count} 个文件');
                }
              case ScheduleTaskEventType.scrapeLibrary:
                final d = LibraryScrapeEventData.fromJson(data.data);
                switch (data.subType) {
                  case ScheduleTaskEventStatus.idle:
                    status = _SnackStatus.idle;
                    title = Text('媒体库刮削开始: ${d.type.name}');
                  case ScheduleTaskEventStatus.update:
                    status = _SnackStatus.loading;
                    title = Text('媒体库刮削中: ${d.type.name}');
                    content = Row(
                      crossAxisAlignment: .start,
                      spacing: 4,
                      children: [
                        Expanded(child: Text('正在刮削: ${d.name ?? ''}')),
                        Text('${d.success + d.failed} / ${d.total}'),
                      ],
                    );
                  case ScheduleTaskEventStatus.done:
                    status = _SnackStatus.done;
                    title = Text('媒体库刮削完成: ${d.type.name}');
                    content = Text('已刮削 ${d.total} 个媒体');
                  case ScheduleTaskEventStatus.error:
                    status = _SnackStatus.error;
                    title = Text('媒体库刮削失败: ${d.type.name}');
                    content = Text('已刮削 ${d.total} 个媒体');
                }
              case ScheduleTaskEventType.palette:
                final d = LibraryPaletteEventData.fromJson(data.data);
                switch (data.subType) {
                  case ScheduleTaskEventStatus.idle:
                    status = _SnackStatus.idle;
                    title = const Text('获取主题色开始');
                  case ScheduleTaskEventStatus.update:
                    status = _SnackStatus.loading;
                    title = const Text('获取主题色中');
                    content = Text('已获取, 成功：${d.success} 失败：${d.failed} / ${d.total}');
                  case ScheduleTaskEventStatus.done:
                    status = _SnackStatus.done;
                    title = const Text('获取主题色完成');
                    content = Text('已获取，成功：${d.success} 失败：${d.failed} / ${d.total}');
                  case ScheduleTaskEventStatus.error:
                    status = _SnackStatus.error;
                    title = const Text('获取主题色失败');
                    content = Text('已获取，成功：${d.success} 失败：${d.failed} / ${d.total}');
                }
            }
          } else {
            status = .loading;
          }

          return Row(
            spacing: 16,
            children: [
              switch (status) {
                _SnackStatus.done => const Icon(Icons.check_circle, color: Colors.lightGreen),
                _SnackStatus.error => Icon(Icons.error, color: Theme.of(context).colorScheme.error),
                _SnackStatus.idle => const Icon(Icons.play_arrow_rounded),
                _SnackStatus.loading => const SizedBox.square(
                  dimension: 16,
                  child: CircularProgressIndicator(strokeWidth: 3),
                ),
              },
              Expanded(
                child: Column(
                  crossAxisAlignment: .stretch,
                  spacing: 2,
                  children: [
                    if (title != null) DefaultTextStyle(style: Theme.of(context).textTheme.titleSmall!, child: title),
                    if (content != null)
                      DefaultTextStyle(style: Theme.of(context).textTheme.bodySmall!, child: content),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
