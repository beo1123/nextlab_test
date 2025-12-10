import 'dart:async';
import 'models.dart';

class ContactRepository {
  Future<List<Contact>> fetchContacts() async {
    await Future.delayed(const Duration(seconds: 1));

    return [
      Contact(name: "Alice", phone: "0123 456 789"),
      Contact(name: "Bob", phone: "0987 654 321"),
      Contact(name: "Charlie", phone: "0909 111 222"),
    ];
  }
}
