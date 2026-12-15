import 'package:flutter_test/flutter_test.dart';
import 'package:prueba_parcia2/core/services/contact_storage_service.dart';
import 'package:prueba_parcia2/core/services/device_action_service.dart';
import 'package:prueba_parcia2/core/utils/validators.dart';
import 'package:prueba_parcia2/models/contact.dart';
import 'package:prueba_parcia2/viewmodels/contacts_viewmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ContactValidators', () {
    test('rejects empty or invalid names', () {
      expect(ContactValidators.validateName(''), isNotNull);
      expect(ContactValidators.validateName('A'), isNotNull);
      expect(ContactValidators.validateName('Ana123'), isNotNull);
      expect(ContactValidators.validateName('María López'), isNull);
    });

    test('rejects invalid phone numbers and accepts valid ones', () {
      expect(ContactValidators.validatePhone(''), isNotNull);
      expect(ContactValidators.validatePhone('12345'), isNotNull);
      expect(ContactValidators.validatePhone('abc1234567'), isNotNull);
      expect(ContactValidators.validatePhone('+52 55 1234 5678'), isNull);
    });
  });

  group('Contact model', () {
    test('serializes and deserializes cleanly', () {
      final Contact original = Contact(
        id: '1',
        name: 'Carlos Ruiz',
        phone: '5512345678',
        createdAt: DateTime(2026, 1, 1),
      );
      final Contact restored = Contact.fromJson(original.toJson());
      expect(restored, equals(original));
      expect(restored.initials, 'CR');
    });
  });

  group('ContactsViewModel', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    test('adds, updates, searches, and deletes contacts with persistence', () async {
      final ContactsViewModel vm = ContactsViewModel(
        storageService: ContactStorageService(),
        deviceActionService: DeviceActionService(),
      );

      await vm.loadContacts();
      expect(vm.contacts, isEmpty);

      final bool added = await vm.addContact(
        name: 'Ana Torres',
        phone: '5511223344',
      );
      expect(added, isTrue);
      expect(vm.contacts.length, 1);

      final String id = vm.contacts.first.id;
      final bool updated = await vm.updateContact(
        id: id,
        name: 'Ana Torres Gómez',
        phone: '5599887766',
      );
      expect(updated, isTrue);
      expect(vm.getById(id)?.phone, '5599887766');

      vm.setSearchQuery('Gómez');
      expect(vm.filteredContacts.length, 1);
      vm.setSearchQuery('Inexistente');
      expect(vm.filteredContacts, isEmpty);
      vm.setSearchQuery('');

      final bool deleted = await vm.deleteContact(id);
      expect(deleted, isTrue);
      expect(vm.contacts, isEmpty);
    });
  });
}
