import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scholar_chat/chatBloc/chatEvents.dart';
import 'package:scholar_chat/chatBloc/chatStates.dart';
import 'package:scholar_chat/constants.dart';
import 'package:scholar_chat/models/message.dart';

class Chatbloc extends Bloc<Chatevents, ChatStates> {
  List<Message> messagesList = [];
  static Chatbloc get(context) => BlocProvider.of(context);
  Chatbloc() : super(ChatIntialStates()) {
    CollectionReference messages =
        FirebaseFirestore.instance.collection(kMessagesCollections);

    on<SendMessageEvent>((event, emit) {
      messages.add(
        {kMessage: event.data, kCreatedAt: DateTime.now(), 'id': event.email},
      );
      emit(ChatSuccessStates());
    });

    on<GetMessagesEvent>((event, emit) async {
      await emit.forEach<QuerySnapshot>(
        messages.orderBy(kCreatedAt, descending: true).snapshots(),
        onData: (snapshot) {
          messagesList.clear();
          for (var doc in snapshot.docs) {
            messagesList.add(Message.fromJson(doc));
          }
          return ChatSuccessStates();
        },
      );
    });
  }
}
