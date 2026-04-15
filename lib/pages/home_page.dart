import 'package:flutter/material.dart';
import '../Components/my_drawer.dart';
import '../Components/user_tile.dart';
import '../services/auth/auth_service.dart';
import '../services/chat/chat_service.dart';
import '../utils/solo_colors.dart';
import 'chat_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ChatService _chatService = ChatService();
  final AuthService _authService = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Позволяем фону заходить под AppBar
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
            "SOLOCHAT",
            style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold, color: Colors.white)
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent, // Прозрачный фон
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () => _authService.signOut(),
            icon: const Icon(Icons.logout_rounded, color: Colors.white),
          )
        ],
      ),
      drawer: const MyDrawer(),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            // Используем локальный ассет
            image: AssetImage("assets/images/home_bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          // Слой затемнения для читаемости списка
          color: Colors.black.withOpacity(0.5),
          child: SafeArea(
            child: _buildUserList(),
          ),
        ),
      ),
    );
  }

  Widget _buildUserList() {
    return StreamBuilder(
      stream: _chatService.getUsersStream(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
              child: Text("Error loading users", style: TextStyle(color: Colors.white))
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator(color: SoloColors.accent));
        }

        final users = snapshot.data ?? [];

        return ListView.builder(
          padding: const EdgeInsets.symmetric(vertical: 10),
          itemCount: users.length,
          itemBuilder: (context, index) {
            final userData = users[index];
            return _buildUserListItem(userData, context);
          },
        );
      },
    );
  }

  Widget _buildUserListItem(Map<String, dynamic> userData, BuildContext context) {
    if (userData["email"] != _authService.getCurrentUser()?.email) {
      return UserTile(
        text: userData["email"],
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatPage(
                  receiverEmail: userData["email"],
                  receiverID: userData["uid"]
              ),
            ),
          );
        },
      );
    }
    return const SizedBox();
  }
}