import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants/app_constants.dart';
import 'core/router/app_routes.dart';
import 'core/services/contact_storage_service.dart';
import 'core/services/device_action_service.dart';
import 'core/theme/app_theme.dart';
import 'models/contact.dart';
import 'viewmodels/contacts_viewmodel.dart';
import 'views/contact_detail_view.dart';
import 'views/contact_form_view.dart';
import 'views/contacts_list_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FrequentContactsApp());
}

class FrequentContactsApp extends StatelessWidget {
  const FrequentContactsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<ContactsViewModel>(
      create: (_) => ContactsViewModel(
        storageService: ContactStorageService(),
        deviceActionService: DeviceActionService(),
      )..loadContacts(),
      child: MaterialApp(
        title: AppConstants.appTitle,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: AppRoutes.contactsList,
        onGenerateRoute: (RouteSettings settings) {
          switch (settings.name) {
            case AppRoutes.contactsList:
              return MaterialPageRoute<void>(
                builder: (_) => const ContactsListView(),
              );
            case AppRoutes.contactForm:
              final Contact? contact = settings.arguments as Contact?;
              return MaterialPageRoute<bool>(
                builder: (_) => ContactFormView(contact: contact),
              );
            case AppRoutes.contactDetail:
              final String contactId = settings.arguments as String;
              return MaterialPageRoute<void>(
                builder: (_) => ContactDetailView(contactId: contactId),
              );
            default:
              return MaterialPageRoute<void>(
                builder: (_) => const ContactsListView(),
              );
          }
        },
      ),
    );
  }
}
