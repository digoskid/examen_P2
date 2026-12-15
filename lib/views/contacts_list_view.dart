import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_constants.dart';
import '../core/router/app_routes.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';
import '../models/contact.dart';
import '../viewmodels/contacts_viewmodel.dart';
import '../core/widgets/contact_list_tile.dart';

/// Main screen displaying the list of frequent contacts.
class ContactsListView extends StatefulWidget {
  const ContactsListView({super.key});

  @override
  State<ContactsListView> createState() => _ContactsListViewState();
}

class _ContactsListViewState extends State<ContactsListView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _handleCall(ContactsViewModel vm, Contact contact) async {
    final bool launched = await vm.callContact(contact.phone);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo abrir la aplicación de teléfono.'),
        ),
      );
    }
  }

  Future<void> _handleSms(ContactsViewModel vm, Contact contact) async {
    final bool launched = await vm.sendSmsToContact(contact.phone);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo abrir la aplicación de mensajes.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ContactsViewModel vm = context.watch<ContactsViewModel>();
    final List<Contact> contacts = vm.filteredContacts;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
                ),
                child: Text(
                  '${vm.contacts.length}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.surface,
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: vm.setSearchQuery,
              decoration: InputDecoration(
                hintText: 'Buscar por nombre o teléfono...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textSecondary,
                  size: 20,
                ),
                suffixIcon: vm.searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          vm.setSearchQuery('');
                        },
                      )
                    : null,
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: vm.isLoading
                ? const Center(child: CircularProgressIndicator())
                : contacts.isEmpty
                    ? _EmptyContactsState(isSearching: vm.searchQuery.isNotEmpty)
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: contacts.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        itemBuilder: (context, index) {
                          final Contact contact = contacts[index];
                          return ContactListTile(
                            contact: contact,
                            onTap: () {
                              Navigator.pushNamed(
                                context,
                                AppRoutes.contactDetail,
                                arguments: contact.id,
                              );
                            },
                            onCall: () => _handleCall(vm, contact),
                            onSms: () => _handleSms(vm, contact),
                          );
                        },
                      ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, AppRoutes.contactForm);
        },
        tooltip: 'Agregar contacto',
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyContactsState extends StatelessWidget {
  final bool isSearching;

  const _EmptyContactsState({required this.isSearching});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                isSearching ? Icons.search_off : Icons.contacts_outlined,
                size: 32,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              isSearching
                  ? 'No se encontraron contactos'
                  : 'Sin contactos frecuentes',
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              isSearching
                  ? 'Intenta con otro nombre o número.'
                  : 'Presiona el botón + para registrar tu primer contacto.',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
