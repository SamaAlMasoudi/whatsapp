import 'package:flutter/material.dart';
import 'package:whats_app/chat_summary.dart';
import 'package:whats_app/search_widget.dart';
import 'data/dummy_data.dart';

void main() {
  runApp(const WhatsApp());
}

class WhatsApp extends StatelessWidget {
  const WhatsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          bottom: const PreferredSize(
            preferredSize: Size.fromHeight(70),
            child: SearchWidget(),
          ),
          leadingWidth: 100,
          leading: const Padding(
            padding: EdgeInsets.only(left: 16.0),
            child: Row(
              children: [
                Icon(Icons.more_vert, color: Colors.white),
                SizedBox(width: 10.0),
                Icon(Icons.camera_alt, color: Colors.white),
              ],
            ),
          ),
          title: Container(
            padding: const EdgeInsets.only(right: 16.0),
            alignment: Alignment.centerRight,
            child: const Text(
              "واتساب",
              style: TextStyle(color: Colors.white),
            ),
          ),
          backgroundColor: Colors.black,
        ),
        body: ListView.builder(
          itemCount: dummyChats.length,
          itemBuilder: (context, index) {
            final chat = dummyChats[index];
            return ChatSummary(chat: chat);
          },
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: const Color.fromARGB(255, 57, 147, 32),
          onPressed: () {},
          child: const Icon(Icons.add_comment, color: Colors.white),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
        bottomNavigationBar: BottomNavigationBar(
          unselectedItemColor: Colors.white,
          selectedItemColor: Colors.green,
          backgroundColor: Colors.black,
          type: BottomNavigationBarType.fixed,
          currentIndex: 3,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.call), label: "المكالمات"),
            BottomNavigationBarItem(
                icon: Icon(Icons.groups_3_outlined), label: "المجتمعات"),
            BottomNavigationBarItem(
                icon: Icon(Icons.refresh), label: "التحديثات"),
            BottomNavigationBarItem(
                icon: Icon(Icons.comment), label: "الدردشات"),
          ],
        ),
      ),
    );
  }
}
