import 'package:url_launcher/url_launcher.dart';

/// Handles native Android device actions (phone calls and SMS).
class DeviceActionService {
  Future<bool> makePhoneCall(String phoneNumber) async {
    final String sanitized = phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    final Uri uri = Uri(scheme: 'tel', path: sanitized);
    if (await canLaunchUrl(uri)) {
      return launchUrl(uri);
    }
    return false;
  }

  Future<bool> sendSms(String phoneNumber) async {
    final String sanitized = phoneNumber.replaceAll(RegExp(r'[\s\-\(\)]'), '');
    final Uri uri = Uri(scheme: 'sms', path: sanitized);
    if (await canLaunchUrl(uri)) {
      return launchUrl(uri);
    }
    return false;
  }
}
