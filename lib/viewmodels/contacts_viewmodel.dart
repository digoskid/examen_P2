import 'package:flutter/foundation.dart';
import '../core/services/contact_storage_service.dart';
import '../core/services/device_action_service.dart';
import '../models/contact.dart';

/// ViewModel managing the frequent contacts list, persistence, and device actions.
class ContactsViewModel extends ChangeNotifier {
  final ContactStorageService _storageService;
  final DeviceActionService _deviceActionService;

  ContactsViewModel({
    required this._storageService,
    required this._deviceActionService,
  });

  List<Contact> _contacts = [];
  String _searchQuery = '';
  bool _isLoading = false;
  String? _errorMessage;

  List<Contact> get contacts => List.unmodifiable(_contacts);
  String get searchQuery => _searchQuery;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<Contact> get filteredContacts {
    if (_searchQuery.trim().isEmpty) {
      return List.unmodifiable(_contacts);
    }
    final String query = _searchQuery.trim().toLowerCase();
    return _contacts.where((c) {
      return c.name.toLowerCase().contains(query) ||
          c.phone.toLowerCase().contains(query);
    }).toList();
  }

  Contact? getById(String id) {
    for (final Contact contact in _contacts) {
      if (contact.id == id) return contact;
    }
    return null;
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  Future<void> loadContacts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final List<Contact> loaded = await _storageService.loadContacts();
      loaded.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      _contacts = loaded;
    } catch (e) {
      _errorMessage = 'No se pudieron cargar los contactos.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addContact({
    required String name,
    required String phone,
  }) async {
    _errorMessage = null;
    final Contact newContact = Contact(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: name.trim(),
      phone: phone.trim(),
      createdAt: DateTime.now(),
    );

    final List<Contact> updated = [..._contacts, newContact]
      ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    try {
      await _storageService.saveContacts(updated);
      _contacts = updated;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al guardar el contacto.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateContact({
    required String id,
    required String name,
    required String phone,
  }) async {
    _errorMessage = null;
    final int index = _contacts.indexWhere((c) => c.id == id);
    if (index == -1) return false;

    final List<Contact> updated = List<Contact>.from(_contacts);
    updated[index] = updated[index].copyWith(
      name: name.trim(),
      phone: phone.trim(),
    );
    updated.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

    try {
      await _storageService.saveContacts(updated);
      _contacts = updated;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al actualizar el contacto.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteContact(String id) async {
    _errorMessage = null;
    final List<Contact> updated = _contacts.where((c) => c.id != id).toList();

    try {
      await _storageService.saveContacts(updated);
      _contacts = updated;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Error al eliminar el contacto.';
      notifyListeners();
      return false;
    }
  }

  Future<bool> callContact(String phoneNumber) {
    return _deviceActionService.makePhoneCall(phoneNumber);
  }

  Future<bool> sendSmsToContact(String phoneNumber) {
    return _deviceActionService.sendSms(phoneNumber);
  }
}
