import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';
import 'management_screen.dart';
import 'schedule_swap_screen.dart';

class MainMenuScreen extends StatefulWidget {
  const MainMenuScreen({super.key});

  @override
  State<MainMenuScreen> createState() => _MainMenuScreenState();
}

class _MainMenuScreenState extends State<MainMenuScreen> {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Navigator(
      key: navigatorKey,
      onGenerateRoute: (settings) {
        Widget page;
        if (settings.name == '/management') {
          page = const ManagementScreen();
        } else if (settings.name == '/schedule_swap') {
          page = const ScheduleSwapScreen();
        } else {
          page = _buildMenuGrid();
        }
        return MaterialPageRoute(builder: (_) => page);
      },
    );
  }

  Widget _buildMenuGrid() {
    final List<Map<String, dynamic>> menuItems = [
      {
        'icon': Icons.add_task,
        'title': 'Añadir tareas',
        'color': AppColors.primaryBlue,
      },
      {
        'icon': Icons.description,
        'title': 'Documentos',
        'color': AppColors.primaryPink,
      },
      {
        'icon': Icons.view_in_ar,
        'title': 'Encuesta 360°',
        'color': Colors.orangeAccent,
      },
      {
        'icon': Icons.settings,
        'title': 'Gestión',
        'color': Colors.blueGrey,
        'route': '/management',
      },
      {
        'icon': Icons.swap_horiz,
        'title': 'Cambiar turno',
        'color': Colors.deepPurple,
        'route': '/schedule_swap',
      },
      {'icon': Icons.groups, 'title': 'Trabajadores', 'color': Colors.teal},
      {'icon': Icons.school, 'title': 'Cursos', 'color': Colors.indigo},
      {
        'icon': Icons.support_agent,
        'title': 'Asistencias',
        'color': Colors.redAccent,
      },
      {'icon': Icons.message, 'title': 'Quejas', 'color': Colors.amber},
    ];

    return Scaffold(
      backgroundColor: AppColors.primaryYellow,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Menú', style: AppTextStyles.heading1),
                    Text(
                      'Explora las herramientas disponibles',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 220, // Responsive grid item size
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.1,
                ),
                delegate: SliverChildBuilderDelegate((context, index) {
                  final item = menuItems[index];
                  return _buildMenuCard(
                    icon: item['icon'],
                    title: item['title'],
                    color: item['color'],
                    onTap: () {
                      if (item.containsKey('route')) {
                        navigatorKey.currentState!.pushNamed(item['route']);
                      }
                    },
                  );
                }, childCount: menuItems.length),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 32)),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: color, size: 32),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
