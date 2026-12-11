import 'package:dating_app/core/widgets/placeholder_screen.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Chats',
      icon: Icons.chat_bubble_outline,
      message: 'Your conversations will appear here.',
    );
  }
}
