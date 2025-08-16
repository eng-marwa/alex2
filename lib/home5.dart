import 'package:alex2/enums/message_state.dart';
import 'package:alex2/extensions/context_extension.dart';
import 'package:alex2/model/constants.dart';
import 'package:alex2/model/string_extension.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        separatorBuilder: (context, index) => Divider(
          color: Colors.grey[200],
          thickness: 1,
          indent: 30,
          endIndent: 30,
        ),
        itemCount: employees.length,
        itemBuilder: (context, index) => ListTile(
          onTap: () => context.showSnackBar(
            employees[index].name,
            actionLabel: 'View Data',
            onPressed: () {
              print('Tapped on ${employees[index].name}');
            },
          ),
          leading: CircleAvatar(
            radius: 35,
            backgroundImage: employees[index].imageUrl != null
                ? NetworkImage(employees[index].imageUrl!)
                : null,
            child: employees[index].imageUrl == null
                ? Text(employees[index].name.getFirstLetter())
                : null,
          ),
          title: Text(employees[index].name),
          subtitle: Text(
            '${employees[index].position}@${employees[index].department}',
          ),
          trailing: SizedBox(
            width: 100,
            child: Row(
              children: [
                IconButton(
                  onPressed: employees[index].phoneNumber != null
                      ? () => _callEmployee(
                          employees[index].phoneNumber!,
                          context,
                        )
                      : null,
                  icon: Icon(
                    Icons.call,
                    color: employees[index].phoneNumber != null
                        ? Colors.green
                        : Colors.grey,
                  ),
                ),
                IconButton(
                  onPressed: employees[index].email != null
                      ? () => _sendEmail(employees[index].email!, context)
                      : null,
                  icon: Icon(
                    Icons.email,
                    color: employees[index].email != null
                        ? Colors.blue
                        : Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _sendEmail(String email, BuildContext context) async {
    try {
      Uri emailUri = Uri.parse('mailto:$email');
      bool b = await canLaunchUrl(emailUri);
      if (b) {
        launchUrl(emailUri);
      }
    } catch (e) {
      print('Error sending email: $e');
      if (context.mounted) {
        context.showSnackBar('Failed to send email', state: MessageState.error);
      }
    }
  }

  Future<void> _callEmployee(String phone, BuildContext context) async {
    try {
      Uri phoneUri = Uri.parse('tel:$phone');
      bool b = await canLaunchUrl(phoneUri);
      if (b) {
        launchUrl(phoneUri);
      }
    } catch (e) {
      print('Error launching phone: $e');
      if (context.mounted) {
        context.showSnackBar(
          'Failed to launch phone call',
          state: MessageState.error,
        );
      }
    }
  }
}
