import 'package:url_launcher/url_launcher.dart';

class HomeHelpers {
  static Future<void> openWhatsApp({
    required String phoneNumber,
    String message = '',
  }) async {
    final Uri url = Uri.parse(
      'https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message)}',
    );
    if (!await launchUrl(url, mode: LaunchMode.externalApplication))
      throw 'Could not launch WhatsApp';
  }

  static Future<void> openCompanyLocation() async {
    final Uri googleMapsUrl = Uri.parse(
      'https://maps.app.goo.gl/ExDE3chkuCoz1pj49?g_st=ic',
    );
    if (!await launchUrl(googleMapsUrl, mode: LaunchMode.externalApplication))
      throw 'Could not open Google Maps';
  }
}
