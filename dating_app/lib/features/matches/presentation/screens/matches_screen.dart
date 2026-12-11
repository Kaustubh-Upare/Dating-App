import 'package:dating_app/core/widgets/placeholder_screen.dart';
import 'package:material_ui/material_ui.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Matches',
      icon: Icons.favorite_outline,
      message: 'Your matches will appear here.',
    );
  }
}
