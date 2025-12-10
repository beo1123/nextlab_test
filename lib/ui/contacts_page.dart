import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/contacts/contacts_bloc.dart';
import '../blocs/contacts/contacts_event.dart';
import '../blocs/contacts/contacts_state.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<ContactsBloc>().add(ContactsRequested());

    return Scaffold(
      appBar: AppBar(title: const Text("Contacts")),
      body: BlocBuilder<ContactsBloc, ContactsState>(
        builder: (context, state) {
          if (state is ContactsLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is ContactsLoaded) {
            return ListView.builder(
              itemCount: state.contacts.length,
              itemBuilder: (context, index) {
                final c = state.contacts[index];
                return ListTile(title: Text(c.name), subtitle: Text(c.phone));
              },
            );
          } else if (state is ContactsFailure) {
            return Center(child: Text("Error: ${state.message}"));
          }

          return const Center(child: Text("No contacts yet"));
        },
      ),
    );
  }
}
