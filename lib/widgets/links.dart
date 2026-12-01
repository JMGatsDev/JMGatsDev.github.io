import 'package:url_launcher/url_launcher.dart';

/// Abre um link em uma nova aba do navegador.
Future<void> openLink(String url) async {
  await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
}
