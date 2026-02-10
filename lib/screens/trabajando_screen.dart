import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';

class TrabajandoScreen extends StatefulWidget {
  const TrabajandoScreen({super.key});

  @override
  State<TrabajandoScreen> createState() => _TrabajandoScreenState();
}

class _TrabajandoScreenState extends State<TrabajandoScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.05).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryYellow,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Título
                Text('Sesión activa', style: AppTextStyles.heading2),
                const SizedBox(height: 48),

                // Círculo principal con estado trabajando
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Hero(
                    tag: 'fichaje-circle',
                    child: ScaleTransition(
                      scale: _pulseAnimation,
                      child: Container(
                        width: 280,
                        height: 280,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryBlue,
                          border: Border.all(
                            color: AppColors.primaryPink,
                            width: 8,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryBlue.withOpacity(0.3),
                              blurRadius: 30,
                              spreadRadius: 10,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Material(
                            color: Colors.transparent,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                // Icono trabajando con rotación suave o estático
                                Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppColors.white.withOpacity(0.2),
                                  ),
                                  child: const Icon(
                                    Icons.work_outline,
                                    size: 60,
                                    color: AppColors.white,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'TRABAJANDO',
                                  style: AppTextStyles.heading2.copyWith(
                                    color: AppColors.white,
                                    letterSpacing: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '08:30:45', // Simulado
                                  style: AppTextStyles.heading1.copyWith(
                                    color: AppColors.white,
                                    fontSize: 32,
                                    fontFamily: 'monospace',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 48),

                // Info card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        _buildInfoRow(Icons.login, 'Entrada hoy', '08:00 AM'),
                        const Divider(height: 24),
                        _buildInfoRow(
                          Icons.timer,
                          'Tiempo transcurrido',
                          '0h 30m',
                        ),
                        const Divider(height: 24),
                        _buildInfoRow(
                          Icons.exit_to_app,
                          'Salida estimada',
                          '17:00 PM',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Botón finalizar con estilo destacado
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.stop_circle_outlined),
                    label: const Text('FINALIZAR JORNADA'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.errorRed,
                      foregroundColor: AppColors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primaryBlue, size: 20),
        const SizedBox(width: 12),
        Text(label, style: AppTextStyles.bodyMedium),
        const Spacer(),
        Text(
          value,
          style: AppTextStyles.bodyLarge.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
