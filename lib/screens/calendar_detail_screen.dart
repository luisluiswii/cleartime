// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';

class CalendarDetailScreen extends StatelessWidget {
  final DateTime selectedDate;

  const CalendarDetailScreen({super.key, required this.selectedDate});

  @override
  Widget build(BuildContext context) {
    // Example data based on day
    final List<Map<String, dynamic>> events = [
      {
        'time': '08:55 AM',
        'duration': 480,
        'title': 'Turno de Trabajo (8h)',
        'type': 'entry',
      }, // 8 hours
      {
        'time': '10:30 AM',
        'duration': 30,
        'title': 'Daily Meeting',
        'type': 'meeting',
      }, // 30 mins
      {
        'time': '01:00 PM',
        'duration': 60,
        'title': 'Almuerzo',
        'type': 'break_start',
      }, // 60 mins
      {
        'time': '04:00 PM',
        'duration': 90,
        'title': 'Revisión Profunda',
        'type': 'work',
      }, // 90 mins
      {
        'time': '06:05 PM',
        'duration': 0,
        'title': 'Salida',
        'type': 'exit',
      }, // Point in time
    ];

    return Scaffold(
      backgroundColor: AppColors.lavenderMist,
      appBar: AppBar(
        title: Text(
          'Detalles del ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
          style: AppTextStyles.heading3,
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: AppColors.mediumSlateBlue),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildDateHeader(),
            const SizedBox(height: 24),
            ...events
                .map((event) => _buildProportionalEventCard(event))
                ,
          ],
        ),
      ),
    );
  }

  Widget _buildDateHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.mediumSlateBlue, AppColors.softPeriwinkle],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.mediumSlateBlue.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Resumen Diario',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '8h 30m',
                style: AppTextStyles.heading1.copyWith(color: Colors.white),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.timer, color: Colors.white, size: 32),
          ),
        ],
      ),
    );
  }

  Widget _buildProportionalEventCard(Map<String, dynamic> event) {
    final bool isEntry = event['type'] == 'entry';
    final bool isExit = event['type'] == 'exit';
    final int duration = event['duration'];

    // Calculate height factor: increased to 1.5 pixel per minute to ensure fit
    // Min height adjusted to 120 for cards with extra content to prevent overflow
    final double minHeight = duration > 60 ? 120.0 : 80.0;
    final double cardHeight = duration > 0
        ? (duration * 1.5).clamp(minHeight, 400.0)
        : 80.0;

    Color accentColor = AppColors.periwinkle;
    IconData icon = Icons.circle;

    if (isEntry) {
      accentColor = AppColors.successGreen;
      icon = Icons.login;
    } else if (isExit) {
      accentColor = AppColors.errorRed;
      icon = Icons.logout;
    } else if (event['type']!.contains('break')) {
      accentColor = AppColors.warningOrange;
      icon = Icons.coffee;
    } else if (event['type'] == 'meeting') {
      accentColor = AppColors.primaryBlue;
      icon = Icons.group;
    } else {
      icon = Icons.work_outline;
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line
          SizedBox(
            width: 50,
            child: Column(
              children: [
                Text(
                  event['time']!.split(' ')[0], // Just the time
                  style: AppTextStyles.bodySmall.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  event['time']!.split(' ')[1], // AM/PM
                  style: AppTextStyles.bodySmall.copyWith(fontSize: 10),
                ),
                if (duration > 0) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${duration}m',
                      style: const TextStyle(
                        fontSize: 9,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          // Vertical Line with Dot
          Container(
            width: 2,
            color: AppColors.lightGrey,
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    margin: const EdgeInsets.only(top: 4),
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: accentColor,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: accentColor.withOpacity(0.4),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Event Card
          Expanded(
            child: Container(
              height: cardHeight,
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(
                12,
              ), // Reduced padding to save space
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.02),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
                border: Border(
                  left: BorderSide(
                    color: accentColor,
                    width: 4,
                  ), // Red line on left
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(icon, color: accentColor, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          event['title']!,
                          style: AppTextStyles.bodyMedium.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (duration > 60) ...[
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.lavenderMist,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Actividad principal del bloque',
                        style: AppTextStyles.bodySmall.copyWith(fontSize: 10),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
