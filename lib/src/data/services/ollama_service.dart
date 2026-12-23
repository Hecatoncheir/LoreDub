// SPDX-License-Identifier: MIT

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';

import '../../domain/ollama.dart';

/// Проверка доступности без загрузки модели в память.
Future<OllamaStatus> checkOllama({http.Client? client}) async {
  final local = client ?? IOClient(HttpClient()..findProxy = (_) => 'DIRECT');
  try {
    final request = http.Request('GET', Uri.http('127.0.0.1:11434', '/api/tags'))
      ..followRedirects = false;
    final response = await local.send(request).timeout(const Duration(seconds: 3));
    if (response.statusCode != 200) return OllamaStatus.offline;
    final body = await response.stream.bytesToString().timeout(const Duration(seconds: 3));
    if (jsonDecode(body) case {'models': final List<Object?> models}) {
      for (final item in models) {
        if (item case {'name': final String name}
            when name.toLowerCase() == gigaChatModel.toLowerCase()) {
          return OllamaStatus.ready;
        }
      }
      return OllamaStatus.missingModel;
    }
  } on Exception {
    return OllamaStatus.offline;
  } finally {
    if (client == null) local.close();
  }
  return OllamaStatus.offline;
}
