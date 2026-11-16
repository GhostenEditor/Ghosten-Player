import 'package:dio/dio.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';

import 'utils.dart';

final dioCacheManager = DioCacheManager(cacheHttpClient);

class DioFileService extends FileService {
  DioFileService(this._dio);

  final Dio _dio;

  @override
  Future<FileServiceResponse> get(String url, {Map<String, String>? headers}) async {
    final Response<List<int>> response = await _dio.get(
      url,
      options: Options(responseType: ResponseType.bytes, headers: headers),
    );

    return _DioFileServiceResponse(response);
  }
}

class _DioFileServiceResponse implements FileServiceResponse {
  _DioFileServiceResponse(this._dioResponse);

  final Response<List<int>> _dioResponse;

  @override
  Stream<List<int>> get content => Stream.value(_dioResponse.data!);

  @override
  int? get contentLength => _dioResponse.data?.length;

  @override
  String? get eTag => _dioResponse.headers.value('etag');

  @override
  String get fileExtension {
    final String contentType = _dioResponse.headers.value('content-type') ?? '';
    if (contentType.contains('png')) {
      return '.png';
    }
    if (contentType.contains('gif')) {
      return '.gif';
    }
    if (contentType.contains('webp')) {
      return '.webp';
    }
    return '.jpg';
  }

  @override
  int get statusCode => _dioResponse.statusCode ?? 0;

  @override
  DateTime get validTill {
    return DateTime.now().add(const Duration(days: 7));
  }
}

class DioCacheManager extends CacheManager {
  DioCacheManager(Dio dio) : super(Config(key, fileService: DioFileService(dio)));
  static const key = 'dioImageCache';
}
