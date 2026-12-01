// Servidor local simples para testar o build: dart run tool/serve.dart
import 'dart:io';

const _types = {
  '.html': 'text/html; charset=utf-8',
  '.js': 'application/javascript',
  '.mjs': 'application/javascript',
  '.json': 'application/json',
  '.wasm': 'application/wasm',
  '.css': 'text/css',
  '.png': 'image/png',
  '.ico': 'image/x-icon',
  '.otf': 'font/otf',
  '.ttf': 'font/ttf',
  '.svg': 'image/svg+xml',
};

Future<void> main() async {
  final root = Directory('build/web').absolute.path;
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 8080);
  stdout.writeln('Servindo $root em http://localhost:8080');
  await for (final req in server) {
    var path = Uri.decodeComponent(req.uri.path);
    if (path.endsWith('/')) path += 'index.html';
    final file = File('$root$path');
    if (!file.absolute.path.startsWith(root) || !await file.exists()) {
      req.response.statusCode = HttpStatus.notFound;
      await req.response.close();
      continue;
    }
    final dot = path.lastIndexOf('.');
    final ext = dot >= 0 ? path.substring(dot) : '';
    req.response.headers.set(
      'Content-Type',
      _types[ext] ?? 'application/octet-stream',
    );
    await req.response.addStream(file.openRead());
    await req.response.close();
  }
}
