import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../widgets/custom_button.dart';
import 'planets_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(AppAssets.exploreBackground, fit: BoxFit.cover),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Explore\nThe\nUniverse', style: AppTextStyles.pageTitle),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: CustomButton(
                  text: 'Explore',
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const PlanetsScreen()),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
