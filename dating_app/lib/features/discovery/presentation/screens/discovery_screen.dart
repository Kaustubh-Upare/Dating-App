import 'package:dating_app/core/widgets/placeholder_screen.dart';
import 'package:material_ui/material_ui.dart';

class DiscoveryScreen extends StatelessWidget {
  const DiscoveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PlaceholderScreen(
      title: 'Discover',
      icon: Icons.explore_outlined,
      message: 'Profiles to discover will appear here.',
    );
  }
}
