import 'package:dating_app/core/widgets/placeholder_screen.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Profile',
      icon: Icons.person_outline,
      message: 'Your profile will appear here.',
    );
  }
}
