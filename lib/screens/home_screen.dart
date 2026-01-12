import 'package:flutter/material.dart';

// Screens import karo
import 'garden_zone_create_screen.dart';
import 'soil_types_create_screen.dart';
import 'plant_create_screen.dart';
import 'care_task_create_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_HomeSection> sections = [
      _HomeSection(
        title: 'Garden Zones',
        icon: Icons.map,
        color: Colors.green,
        description: 'Manage garden areas like Front Yard, Backyard, Balcony',
        builder: (_) => const GardenZoneCreateScreen(),
      ),
      _HomeSection(
        title: 'Soil Types',
        icon: Icons.grass,
        color: Colors.brown,
        description: 'Manage soil types like Sandy, Clay, Loam',
        builder: (_) => const SoilTypeCreateScreen(),
      ),
      _HomeSection(
        title: 'Plants',
        icon: Icons.local_florist,
        color: Colors.pink,
        description: 'Add and manage your plants',
        builder: (_) => const PlantCreateScreen(),
      ),
      _HomeSection(
        title: 'Care Tasks',
        icon: Icons.checklist,
        color: Colors.blue,
        description: 'Watering, Pruning, Fertilizing tasks',
        builder: (_) => const CareTaskCreateScreen(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'GrowEasy Garden',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: sections.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final section = sections[index];

            return InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: section.builder),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.3),
                      blurRadius: 8,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(section.icon, size: 60, color: section.color),
                    const SizedBox(height: 12),
                    Text(
                      section.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        section.description,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Strongly typed model for HomeScreen sections
class _HomeSection {
  final String title;
  final IconData icon;
  final Color color;
  final String description;
  final WidgetBuilder builder;

  _HomeSection({
    required this.title,
    required this.icon,
    required this.color,
    required this.description,
    required this.builder,
  });
}
