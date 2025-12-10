import 'package:flutter_bloc/flutter_bloc.dart';
import 'contacts_event.dart';
import 'contacts_state.dart';
import '../../data/contact_repository.dart';

class ContactsBloc extends Bloc<ContactsEvent, ContactsState> {
  final ContactRepository contactRepository;

  ContactsBloc({required this.contactRepository}) : super(ContactsInitial()) {
    on<ContactsRequested>(_onContactsRequested);
  }

  Future<void> _onContactsRequested(
    ContactsRequested event,
    Emitter<ContactsState> emit,
  ) async {
    emit(ContactsLoading());
    try {
      final contacts = await contactRepository.fetchContacts();
      emit(ContactsLoaded(contacts));
    } catch (e) {
      emit(ContactsFailure(e.toString()));
    }
  }
}
