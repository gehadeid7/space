import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../models/planet_model.dart';
import '../widgets/custom_button.dart';
import '../widgets/stacked_app_bar.dart';
import 'planet_details_screen.dart';

class PlanetsScreen extends StatefulWidget {
  const PlanetsScreen({super.key});

  @override
  State<PlanetsScreen> createState() => _PlanetsScreenState();
}

class _PlanetsScreenState extends State<PlanetsScreen> {
  final PageController _controller = PageController();
  int _index = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() => _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );

  void _previous() => _controller.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );

  @override
  Widget build(BuildContext context) {
    final planet = planets[_index];

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          const StackedAppBar(
            topTitle: 'Explore',
            bottomTitle: 'Which planet\nwould you like to explore?',
          ),

          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: planets.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.all(24),
                child: Image.asset(
                  planets[i].image,
                  fit: BoxFit.contain,
                  cacheWidth: 800,
                ),
              ),
            ),
          ),

          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleActionButton(
                        icon: Icons.arrow_back,
                        onPressed: _previous,
                      ),
                      Expanded(
                        child: Text(
                          planet.name,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.titleLarge,
                        ),
                      ),
                      CircleActionButton(
                        icon: Icons.arrow_forward,
                        onPressed: _next,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  CustomButton(
                    text: 'Explore ${planet.name}',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PlanetDetailsScreen(planet: planet),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
