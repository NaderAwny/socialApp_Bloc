import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scholar_chat/chatBloc/chatBloc.dart';
import 'package:scholar_chat/chatBloc/chatEvents.dart';
import 'package:scholar_chat/chatBloc/chatStates.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/widgets/chat_buble.dart';
import 'package:scholar_chat/pages/login_page.dart';

// ignore: must_be_immutable
class ChatPage extends StatelessWidget {
  static String id = 'ChatPage';

  final _controller = ScrollController();

  TextEditingController controller = TextEditingController();

  ChatPage({super.key});

  void _sendMessage(BuildContext context, String email) {
    final data = controller.text;
    print('Attempting to send message: "$data" with email: "$email"'); // Debug

    if (data.trim().isNotEmpty) {
      if (email.isEmpty) {
        print('ERROR: Email is empty!'); // Debug
        return;
      }

      //  context.read<Chatcubit>().SendMessage(data: data, email: email);
      Chatbloc.get(context).add(SendMessageEvent(data: data, email: email));
      // context.read<Chatbloc>().add(SendMessagwEvent(data: data, email: email));
      controller.clear();
      _controller.animateTo(0,
          duration: Duration(milliseconds: 500), curve: Curves.easeIn);
    } else {
      print('Message is empty, not sending'); // Debug
    }
  }

  @override
  Widget build(BuildContext context) {
    final String email =
        (ModalRoute.of(context)!.settings.arguments as String?) ?? '';

    print('ChatPage email: "$email"'); // Debug

    // Redirect to login if email is empty
    if (email.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacementNamed(context, LoginPage.id);
      });
      return Scaffold(
        body: Center(
          child: Text('Redirecting to login...'),
        ),
      );
    }

    return BlocProvider(
      create: (context) => Chatbloc()..add(GetMessagesEvent()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              automaticallyImplyLeading: false,
              backgroundColor: kPrimaryColor,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    kLogo,
                    height: 50,
                  ),
                  Text('chat'),
                ],
              ),
              centerTitle: true,
            ),
            body: Column(
              children: [
                Expanded(
                  child: BlocBuilder<Chatbloc, ChatStates>(
                    builder: (context, state) {
                      //  final messagesList = Chatcubit.get(context).messagesList;
                      //  final messagesList =context.read<Chatbloc>().messagesList;
                      final messagesList = Chatbloc.get(context).messagesList;
                      return ListView.builder(
                          reverse: true,
                          controller: _controller,
                          itemCount: messagesList.length,
                          itemBuilder: (context, index) {
                            return messagesList[index].id == email
                                ? ChatBuble(
                                    message: messagesList[index],
                                  )
                                : ChatBubleForFriend(
                                    message: messagesList[index]);
                          });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: TextField(
                    controller: controller,
                    onSubmitted: (data) {
                      _sendMessage(context, email);
                    },
                    decoration: InputDecoration(
                      hintText: 'Send Message',
                      suffixIcon: GestureDetector(
                        onTap: () {
                          _sendMessage(context, email);
                        },
                        child: Icon(
                          Icons.send,
                          color: kPrimaryColor,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide(
                          color: kPrimaryColor,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
