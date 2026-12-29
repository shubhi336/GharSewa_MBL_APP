import 'package:material_ui/material_ui.dart';
import 'package:ghar_sewa/theme/app_theme.dart';

class BookingsTab extends StatelessWidget {
  const BookingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Bookings'),
      ),
      body: const SafeArea(
        child: SizedBox.expand(),
      ),
    );
  }
}
