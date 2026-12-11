import 'package:material_ui/material_ui.dart';
import 'package:ghar_sewa/theme/app_theme.dart';

/// Empty dashboard page displaying only the app background.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
    );
  }
}
