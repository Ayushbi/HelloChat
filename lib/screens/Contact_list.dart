import 'dart:async';

import 'package:demo_app/services/userInfo.dart';
import 'package:demo_app/utils/%20%20%20%20phone_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:share_plus/share_plus.dart';

class ContactList extends StatefulWidget {
  const ContactList({super.key});

  @override
  State<ContactList> createState() => _ContactListState();
}

class _ContactListState extends State<ContactList> {
  List<Contact> contacts = [];
  bool Loading = true;

  Set<int> processing_index = {};

  @override
  void initState() {
    super.initState();
    getContacts();
  }

  Future<void> getContacts() async {
    try {
      final permission = await FlutterContacts.permissions.request(
        PermissionType.read,
      );

      if (permission != PermissionStatus.granted) {
        if (mounted) {
          setState(() => Loading = false);
        }
        return;
      }

      final fetchedContacts = await FlutterContacts.getAll(
        properties: {ContactProperty.phone},
      );

      if (!mounted) return;

      setState(() {
        contacts = fetchedContacts;
        Loading = false;
      });
    } catch (e) {
      debugPrint('Error loading contacts: $e');
      if (mounted) {
        setState(() => Loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Contacts",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12),
                child: ListView.builder(
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      leading: CircleAvatar(
                        child: Icon(Icons.contacts_outlined),
                      ),
                      title: Text(
                        (contacts[index].displayName ?? '').isNotEmpty
                            ? contacts[index].displayName ?? ''
                            : 'No name',
                      ),
                      subtitle: Text(
                        contacts[index].phones.isNotEmpty
                            ? contacts[index].phones.first.number
                            : 'No phone number',
                      ),

                      trailing: processing_index.contains(index)
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Icon(Icons.sim_card),
                      onTap: () async {
                        try {
                          if (contacts[index].phones.isNotEmpty) {
                            setState(() {
                              processing_index.add(index);
                            });

                            await Future.delayed(Duration(seconds: 1));

                            final phone = contacts[index].phones.first.number;
                            final normalizedPhone = normalizePhone(phone);

                            final result = await Userinfo.checkuser(normalizedPhone);

                            if (!mounted) return;

                            if (result['user'] == true) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  duration: Duration(seconds: 1),
                                  content: Text("user registered"),
                                ),
                              );
                            } else {
                              SharePlus.instance.share(
                                ShareParams(
                                  title:
                                      "Contact is not registered. Share this app!",
                                  text: 'Hey! Try my chat app.',
                                ),
                              );
                            }
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(SnackBar(content: Text("Error${e}")));
                        } finally {
                          if (mounted) {
                            setState(() {
                              processing_index.remove(index);
                            });
                          }
                        }
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
