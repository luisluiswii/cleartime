import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';
import 'calendar_detail_screen.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  // Using March 2026 to match other screens
  final int currentMonth = 3;
  final int currentYear = 2026;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lavenderMist,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Calendario', style: AppTextStyles.heading2),
                  Text(
                    'Gestión de turnos y eventos',
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Calendar Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.mediumSlateBlue.withOpacity(0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildCalendarHeader(),
                        const SizedBox(height: 24),
                        _buildWeekDays(),
                        const SizedBox(height: 12),
                        _buildCalendarGrid(),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Legend
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    alignment: WrapAlignment.center,
                    children: [
                      _buildLegendItem(AppColors.successGreen, 'Asistencia'),
                      _buildLegendItem(AppColors.warningOrange, 'Incidencia'),
                      _buildLegendItem(AppColors.errorRed, 'Ausencia'),
                      _buildLegendItem(AppColors.primaryBlue, 'Reunión'),
                    ],
                  ),

                  const SizedBox(height: 24),
                  Text('Resumen Mensual', style: AppTextStyles.heading3),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildSummaryCard(
                          'Horas',
                          '160h',
                          Icons.timer,
                          AppColors.mediumSlateBlue,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildSummaryCard(
                          'Días',
                          '22',
                          Icons.calendar_month,
                          AppColors.softPeriwinkle,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(text, style: AppTextStyles.bodySmall),
      ],
    );
  }

  Widget _buildCalendarHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              'Marzo',
              style: AppTextStyles.heading2.copyWith(
                color: AppColors.mediumSlateBlue,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              '2026',
              style: AppTextStyles.heading2.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.normal,
              ),
            ),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.lavenderVeil,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.calendar_today,
            color: AppColors.mediumSlateBlue,
            size: 20,
          ),
        ),
      ],
    );
  }

  Widget _buildWeekDays() {
    final days = ['L', 'M', 'M', 'J', 'V', 'S', 'D'];
    return Row(
      children: days
          .map(
            (day) => Expanded(
              child: Center(
                child: Text(
                  day,
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildCalendarGrid() {
    // Mock event data: day -> list of dot colors
    final Map<int, List<Color>> events = {
      5: [AppColors.successGreen], // Turno normal
      12: [AppColors.successGreen, AppColors.primaryPink], // Turno + reunión
      19: [AppColors.warningOrange], // Tarde/Incidencia
      24: [AppColors.successGreen, AppColors.primaryBlue], // Seleccionado
      26: [AppColors.errorRed], // Falta
    };

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 0.8, // Slightly taller for dots
      ),
      itemCount: 35, // 5 rows x 7 cols
      itemBuilder: (context, index) {
        final dayNumber = index - 1; // Start day

        if (dayNumber < 1 || dayNumber > 31) {
          return const SizedBox();
        }

        final dayEvents = events[dayNumber] ?? [];
        final bool isSelected = dayNumber == 24;
        // final bool isToday = dayNumber == 29;

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) =>
                    CalendarDetailScreen(
                      selectedDate: DateTime(
                        currentYear,
                        currentMonth,
                        dayNumber,
                      ),
                    ),
                transitionsBuilder:
                    (context, animation, secondaryAnimation, child) {
                      const begin = Offset(0.0, 1.0);
                      const end = Offset.zero;
                      const curve = Curves.easeOutQuart;

                      var tween = Tween(
                        begin: begin,
                        end: end,
                      ).chain(CurveTween(curve: curve));

                      return SlideTransition(
                        position: animation.drive(tween),
                        child: FadeTransition(opacity: animation, child: child),
                      );
                    },
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.mediumSlateBlue
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: isSelected
                  ? null
                  : Border.all(
                      color: dayEvents.isNotEmpty
                          ? AppColors.lavenderVeil
                          : Colors.grey.withOpacity(0.1),
                    ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '$dayNumber',
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                    fontWeight: (isSelected || dayEvents.isNotEmpty)
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
                if (dayEvents.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: dayEvents
                        .map(
                          (color) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? Colors.white.withOpacity(0.7)
                                  : color,
                              shape: BoxShape.circle,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSummaryCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(title, style: AppTextStyles.bodySmall),
          const SizedBox(height: 4),
          Text(
            value,
            style: AppTextStyles.heading3.copyWith(color: color, fontSize: 20),
          ),
        ],
      ),
    );
  }
}
