import 'dart:convert';

import 'package:api/api.dart';
import 'package:flutter/services.dart';

class Client implements ApiClient {
  @override
  Uri get baseUrl => Uri();

  @override
  Future<T?> delete<T>(ApiPath path, {Object? data}) {
    return _mock<T>(path, data as Map<String, dynamic>?);
  }

  @override
  Future<T?> get<T>(ApiPath path, {Map<String, dynamic>? queryParameters}) {
    return _mock<T>(path, queryParameters);
  }

  @override
  Future<T?> post<T>(ApiPath path, {Object? data}) {
    return _mock<T>(path, data as Map<String, dynamic>?);
  }

  @override
  Future<T?> put<T>(ApiPath path, {Object? data}) {
    return _mock<T>(path, data as Map<String, dynamic>?);
  }

  @override
  Stream<T> streamWithCallback<T, D>(Future<dynamic> future, T Function(D) callback) async* {}

  Future<T?> _mock<T>(ApiPath path, [Map<String, dynamic>? data]) async {
    final String? filename = switch (path) {
      ApiPath.fileInfo => path.name,
      ApiPath.fileList => path.name,
      ApiPath.playbackInfo => throw UnimplementedError(),
      ApiPath.playerHistory => path.name,
      ApiPath.subtitleQueryById => path.name,
      ApiPath.settingScraperQuery => throw UnimplementedError(),
      ApiPath.scheduleTaskEvent => null,
      ApiPath.sessionStatus => throw UnimplementedError(),
      ApiPath.sessionCreate => throw UnimplementedError(),
      ApiPath.dnsOverrideQueryAll => path.name,
      ApiPath.serverQueryAll => path.name,
      ApiPath.searchFuzzy => path.name,
      ApiPath.playlistQueryAll => path.name,
      ApiPath.playlistQueryById => throw UnimplementedError(),
      ApiPath.playlistChannelsQueryById => throw UnimplementedError(),
      ApiPath.epgQueryByChannelId => throw UnimplementedError(),
      ApiPath.storageQueryAll => path.name,
      ApiPath.storageSettingQueryById => throw UnimplementedError(),
      ApiPath.movieRecommendation => path.name,
      ApiPath.movieQueryAll => path.name,
      ApiPath.movieQueryById => path.name,
      ApiPath.movieNextToPlayQueryAll => path.name,
      ApiPath.movieScraperSearch => path.name,
      ApiPath.tvRecommendation => path.name,
      ApiPath.tvSeriesQueryAll => path.name,
      ApiPath.tvSeriesQueryById => path.name,
      ApiPath.tvSeriesNextToPlayQueryAll => path.name,
      ApiPath.tvSeriesScraperSearch => path.name,
      ApiPath.tvSeasonQueryById => path.name,
      ApiPath.tvEpisodeQueryAll => throw UnimplementedError(),
      ApiPath.tvEpisodeQueryById => path.name,
      ApiPath.libraryQueryAll => path.name,
      ApiPath.genreQueryAll => throw UnimplementedError(),
      ApiPath.studioQueryAll => throw UnimplementedError(),
      ApiPath.keywordQueryAll => throw UnimplementedError(),
      ApiPath.castQueryAll => throw UnimplementedError(),
      ApiPath.crewQueryAll => throw UnimplementedError(),
      ApiPath.networkDiagnostics => throw UnimplementedError(),
      ApiPath.dlnaDiscover => throw UnimplementedError(),
      ApiPath.dlnaGetPositionInfo => throw UnimplementedError(),
      ApiPath.dlnaGetCurrentTransportActions => throw UnimplementedError(),
      ApiPath.dlnaGetMediaInfo => throw UnimplementedError(),
      ApiPath.dlnaGetTransportInfo => throw UnimplementedError(),
      ApiPath.dlnaGetDeviceCapabilities => throw UnimplementedError(),
      ApiPath.dlnaGetMute => throw UnimplementedError(),
      ApiPath.dlnaGetVolume => throw UnimplementedError(),
      _ => null,
    };
    if (filename != null) {
      final String raw = await rootBundle.loadString('assets/data/$filename.json');
      return jsonDecode(raw) as T;
    } else {
      return null;
    }
  }
}
