import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/contact.dart';
import '../constants/app_constants.dart';

/// Persists and retrieves frequent contacts using SharedPreferences.
class ContactStorageService {
  Future<List<Contact>> loadContacts() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? rawJson = prefs.getString(AppConstants.contactsStorageKey);
    if (rawJson == null || rawJson.isEmpty) {
      return [];
    }

    final List<dynamic> decoded = jsonDecode(rawJson) as List<dynamic>;
    return decoded
        .map((item) => Contact.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveContacts(List<Contact> contacts) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String encoded = jsonEncode(
      contacts.map((c) => c.toJson()).toList(),
    );
    await prefs.setString(AppConstants.contactsStorageKey, encoded);
  }
}
