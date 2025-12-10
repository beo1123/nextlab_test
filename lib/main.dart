import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/auth_repository.dart';
import 'data/contact_repository.dart';
import 'blocs/auth/auth_bloc.dart';
import 'blocs/contacts/contacts_bloc.dart';
import 'ui/login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepository();
    final contactRepository = ContactRepository();

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc(authRepository: authRepository)),
        BlocProvider(
          create: (_) => ContactsBloc(contactRepository: contactRepository),
        ),
      ],
      child: MaterialApp(
        title: 'Mobile Test',
        theme: ThemeData(primarySwatch: Colors.blue),
        home: const LoginPage(),
      ),
    );
  }
}
