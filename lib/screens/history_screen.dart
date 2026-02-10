import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryYellow,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Título
              Center(
                child: Text('Historial del mes', style: AppTextStyles.heading2),
              ),
              const SizedBox(height: 24),

              // Lista de días con estado
              _buildHistoryItem(
                'Noviembre 24, 2025',
                'Lunes, 8h 30m',
                'Tiempo fichado',
                AppColors.successGreen,
                'Junio, 12:00',
              ),
              const SizedBox(height: 12),

              _buildHistoryItem(
                'Noviembre 25, 2025',
                'Martes, 0h 00m',
                'Rango no justificada',
                AppColors.errorRed,
                '',
              ),
              const SizedBox(height: 12),

              _buildHistoryItem(
                'Noviembre 26, 2025',
                'Lunes, 8h 30m',
                'Tiempo fichado',
                AppColors.successGreen,
                'Junio, 16:00',
              ),
              const SizedBox(height: 12),

              _buildHistoryItem(
                'Noviembre 27, 2025',
                'Lunes, 4h 30m',
                'Rango pendiente',
                AppColors.warningOrange,
                'Agosto, 03:01',
              ),
              const SizedBox(height: 12),

              _buildHistoryItem(
                'Noviembre 28, 2025',
                'Lunes, 9h 7min',
                'Tiempo fichado',
                AppColors.successGreen,
                'Agosto, 03:01',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryItem(
    String date,
    String duration,
    String status,
    Color statusColor,
    String time,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: statusColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryBlue, width: 2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: AppTextStyles.bodyLarge.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(duration, style: AppTextStyles.bodyMedium),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (time.isNotEmpty)
            Column(
              children: [
                Icon(Icons.access_time, color: statusColor, size: 24),
                Text(time, style: AppTextStyles.bodySmall),
              ],
            ),
        ],
      ),
    );
  }
}
