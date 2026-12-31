import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../models/planet_model.dart';
import '../widgets/stacked_app_bar.dart';

class PlanetDetailsScreen extends StatefulWidget {
  const PlanetDetailsScreen({super.key, required this.planet});

  final PlanetModel planet;

  @override
  State<PlanetDetailsScreen> createState() => _PlanetDetailsScreenState();
}

class _PlanetDetailsScreenState extends State<PlanetDetailsScreen> {
  final Flutter3DController _controller = Flutter3DController();

  @override
  Widget build(BuildContext context) {
    final planet = widget.planet;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          StackedAppBar(
            topTitle: planet.name,
            bottomTitle: planet.title,
            bottomTitleAlignment: Alignment.centerLeft,
            showBackButton: true,
          ),

          SizedBox(
            height: 320,
            child: Flutter3DViewer(
              controller: _controller,
              src: planet.model,
              progressBarColor: AppColors.red,
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('About', style: AppTextStyles.titleLarge),
                const SizedBox(height: 8),
                Text(planet.about, style: AppTextStyles.bodyLarge),
                const SizedBox(height: 16),
                _Stat('Distance from Sun (km)', planet.distanceFromSun),
                _Stat('Length of Day (hours)', planet.lengthOfDay),
                _Stat('Orbital Period (Earth years)', planet.orbitalPeriod),
                _Stat('Radius (km)', planet.radius),
                _Stat('Mass (kg)', planet.mass),
                _Stat('Gravity (m/s²)', planet.gravity),
                _Stat('Surface Area (km²)', planet.surfaceArea),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationColor: AppColors.white,
              ),
            ),
            TextSpan(text: ' : $value'),
          ],
        ),
        style: AppTextStyles.bodyLarge,
      ),
    );
  }
}
