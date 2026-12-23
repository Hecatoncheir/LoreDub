// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:lore_dub/src/data/services/ollama_service.dart';
import 'package:lore_dub/src/domain/ollama.dart';

void main() {
  test('проверяет только локальный сервер, различает отсутствие модели и сервера', () async {
    Future<OllamaStatus> check(String body, [int code = 200]) => checkOllama(
      client: MockClient((request) async {
        expect(request.url.toString(), 'http://127.0.0.1:11434/api/tags');
        expect(request.followRedirects, isFalse);
        return http.Response(body, code);
      }),
    );
    expect(await check('{"models":[{"name":"$gigaChatModel"}]}'), OllamaStatus.ready);
    expect(await check('{"models":[{"name":"other"}]}'), OllamaStatus.missingModel);
    expect(await check('not json'), OllamaStatus.offline);
    expect(await check('{}'), OllamaStatus.offline);
    expect(await check('', 503), OllamaStatus.offline);
  });
}
