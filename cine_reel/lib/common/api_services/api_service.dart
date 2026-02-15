import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/my_debouncer.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/models/status_message_model.dart';
import 'package:cine_reel/utilities/const_res.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class CancelToken {
  bool _isCancelled = false;

  bool get isCancelled => _isCancelled;

  void cancel() {
    _isCancelled = true;
  }
}

class ApiService {
  static final shared = ApiService();
  final Map<CancelToken, http.Client> _activeClients = {};

  Map<String, String> get header {
    Map<String, String> map = {'apikey': '123'};
    String? token = SessionManager.shared.getAuthToken()?.authToken;
    if (token != null) {
      map['authToken'] = token;
    }
    return map;
  }

  Future<T> call<T>({
    required String url,
    Map<String, dynamic>? param,
    CancelToken? cancelToken,
    T Function(Map<String, dynamic> json)? fromJson,
    void Function(String? error)? onError,
  }) async {
    final client = http.Client();
    if (cancelToken != null) {
      _activeClients[cancelToken] = client;
    }

    Map<String, dynamic> params = {};
    param?.removeWhere((key, value) => value == null);
    param?.forEach((key, value) {
      if (value is List) {
        for (int i = 0; i < value.length; i++) {
          params['$key[$i]'] = jsonEncode(value[i]);
        }
      } else {
        params[key] = "$value";
      }
    });

    Loggers.info("URL: $url");
    Loggers.info("Headers: ${JsonEncoder.withIndent('  ').convert(header)}");
    Loggers.info("Parameters: ${params.isEmpty ? "Empty" : JsonEncoder.withIndent('  ').convert(params)}");

    try {
      final response = await client.post(Uri.parse(url), headers: header, body: params);

      if (cancelToken?.isCancelled ?? false) {
        if (kDebugMode) {
          Loggers.warning("Request cancelled: $url");
        }
        throw Exception('Request was cancelled');
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decodedResponse = jsonDecode(response.body) as Map<String, dynamic>;
        final prettyString = const JsonEncoder.withIndent('  ').convert(decodedResponse);
        Loggers.info(prettyString);

        // Use the provided `fromJson` function to parse the response

        var model = StatusMessageModel.fromJson(decodedResponse);
        if (model.status == false) {
          Loggers.error(model.message);
          if (onError != null) {
            onError(model.message);
          }
        }
        if (fromJson != null) {
          return fromJson(decodedResponse);
        }

        // If no `fromJson` is provided, return the raw response
        return decodedResponse as T;
      } else if (response.statusCode == 404) {
        Loggers.error('Please check baseURL:$baseURL in const_res.dart file');
        if (onError != null) {
          onError('URL Error: ${response.statusCode} - $url');
        }
        throw Exception("URL Error: ${response.statusCode} - $url");
      } else if (response.statusCode == 401) {
        MyDebouncer.shared.run(milliseconds: 1000, () {
          BaseController.share.clearSession();
        });
        throw Exception("Auth Error: ${response.statusCode} - $url");
      } else {
        final errorBody = response.body;
        final errorMessage = _extractErrorMessage(errorBody);
        Loggers.error(errorMessage);
        if (onError != null) {
          onError("HTTP Error: ${response.statusCode} - ${response.reasonPhrase}");
        }
        // Handle HTTP errors
        throw Exception("HTTP Error: ${response.statusCode} - ${response.reasonPhrase}");
      }
    } on HttpException {
      if (onError != null) {
        onError(null);
      }
      throw Exception('Could not connect to the server');
    } on FormatException catch (e) {
      if (onError != null) {
        onError(null);
      }
      Loggers.error("Invalid JSON format: ${e.source}");
      throw Exception("Invalid JSON format: ${e.message}");
    } on Exception catch (e) {
      if (onError != null) {
        onError(null);
      }
      Loggers.error("Unexpected error: $e");
      rethrow;
    } finally {
      _cleanupClient(cancelToken);
    }
  }

  Future<T> multiPartCallApi<T>({
    required String url,
    Map<String, dynamic>? param,
    required Map<String, List<XFile?>> filesMap,
    Function(double percentage)? onProgress,
    CancelToken? cancelToken,
    T Function(Map<String, dynamic> json)? fromJson,
  }) async {
    final client = http.Client();
    if (cancelToken != null) {
      _activeClients[cancelToken] = client;
    }

    final request = MultipartRequest(
      'POST',
      Uri.parse(url),
      onProgress: (bytes, totalBytes) {
        if (onProgress != null) {
          onProgress(bytes / totalBytes);
        }
      },
    );

    Map<String, String> params = {};
    param?.removeWhere((key, value) => value == null);
    param?.forEach((key, value) {
      params[key] = "$value";
    });

    request.fields.addAll(params);
    request.headers.addAll(header);

    filesMap.forEach((keyName, files) {
      for (var xFile in files) {
        if (xFile != null && xFile.path.isNotEmpty) {
          final file = File(xFile.path);
          final multipartFile = http.MultipartFile(
            keyName,
            file.readAsBytes().asStream(),
            file.lengthSync(),
            filename: xFile.name,
          );
          request.files.add(multipartFile);
        }
      }
    });

    Loggers.info("URL: $url");
    Loggers.info("Headers: ${JsonEncoder.withIndent('  ').convert(header)}");
    Loggers.info("Parameters: ${params.isEmpty ? "Empty" : JsonEncoder.withIndent('  ').convert(params)}");

    try {
      final responseStream = await client.send(request);

      if (cancelToken?.isCancelled ?? false) {
        Loggers.warning("Request cancelled: $url");
        throw Exception('Request was cancelled');
      }

      final responseStr = await responseStream.stream.bytesToString();

      if (responseStream.statusCode >= 200 && responseStream.statusCode < 300) {
        final decodedResponse = jsonDecode(responseStr) as Map<String, dynamic>;
        final prettyString = const JsonEncoder.withIndent('  ').convert(decodedResponse);
        Loggers.info(prettyString);

        // Use the provided `fromJson` function to parse the response
        if (fromJson != null) {
          return fromJson(decodedResponse);
        }

        // If no `fromJson` is provided, return the raw response
        return decodedResponse as T;
      } else if (responseStream.statusCode == 404) {
        Loggers.error('Please check baseURL in const_res.dart file');
        throw Exception("URL Error: ${responseStream.statusCode} - $url");
      } else {
        final errorMessage = _extractErrorMessage(responseStr);
        Loggers.error(errorMessage);
        throw Exception("HTTP Error: ${responseStream.statusCode} - ${responseStream.reasonPhrase}");
      }
    } on HttpException {
      throw Exception('Could not connect to the server');
    } on FormatException catch (e) {
      Loggers.error("Invalid JSON format: ${e.message}");
      throw Exception("Invalid JSON format: ${e.message}");
    } on Exception catch (e) {
      Loggers.error("Unexpected error: $e");
      rethrow;
    } finally {
      _cleanupClient(cancelToken);
    }
  }

  void _cleanupClient(CancelToken? cancelToken) {
    if (cancelToken != null) {
      _activeClients[cancelToken]?.close();
      _activeClients.remove(cancelToken);
    }
  }

  String _extractErrorMessage(String responseBody) {
    final regex = RegExp(
      r'<!--\s*(.*?)\s*#0 ', // Matches everything between <!-- and #0
      dotAll: true,
    );
    final match = regex.firstMatch(responseBody);
    return match?.group(1)?.trim() ?? "Unknown error occurred: ${_shorten(responseBody)}";
  }

  /// Shortens the response body if no specific error is found
  String _shorten(String responseBody) {
    const maxLength = 100;
    return responseBody.length > maxLength ? "${responseBody.substring(0, maxLength)}..." : responseBody;
  }
}

class MultipartRequest extends http.MultipartRequest {
  MultipartRequest(super.method, super.url, {this.onProgress});

  final void Function(int bytes, int totalBytes)? onProgress;

  @override
  http.ByteStream finalize() {
    final byteStream = super.finalize();
    final total = contentLength;
    int bytes = 0;

    final transformer = StreamTransformer<List<int>, List<int>>.fromHandlers(
      handleData: (data, sink) {
        bytes += data.length;
        if (onProgress != null) {
          onProgress!(bytes, total);
        }
        sink.add(data);
      },
    );

    return http.ByteStream(byteStream.transform(transformer));
  }
}
