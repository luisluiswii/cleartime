import 'package:flutter/material.dart';
import '../core/constants/colors.dart';
import '../core/constants/text_styles.dart';

class ManagementScreen extends StatefulWidget {
  const ManagementScreen({super.key});

  @override
  State<ManagementScreen> createState() => _ManagementScreenState();
}

class _ManagementScreenState extends State<ManagementScreen> {
  final ScrollController _scrollController = ScrollController();
  final double _scrollZoneHeight = 50.0;
  final double _scrollSpeed = 5.0;

  void _checkScroll(DragUpdateDetails details) {
    // Basic verification to avoid errors if context is not valid
    if (!mounted) return;

    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final double dy = renderBox.globalToLocal(details.globalPosition).dy;
    final double height = renderBox.size.height;

    if (dy < _scrollZoneHeight) {
      if (_scrollController.hasClients &&
          _scrollController.position.pixels > 0) {
        _scrollController.animateTo(
          _scrollController.position.pixels - _scrollSpeed,
          duration: const Duration(milliseconds: 16),
          curve: Curves.linear,
        );
      }
    } else if (dy > height - _scrollZoneHeight) {
      if (_scrollController.hasClients &&
          _scrollController.position.pixels <
              _scrollController.position.maxScrollExtent) {
        _scrollController.animateTo(
          _scrollController.position.pixels + _scrollSpeed,
          duration: const Duration(milliseconds: 16),
          curve: Curves.linear,
        );
      }
    }
  }

  // Mock Data
  List<Map<String, dynamic>> shifts = [
    {
      'id': 'shift1',
      'time': '08:00 - 16:00',
      'role': 'Cajero/a',
      'location': 'Planta Baja',
      'urgency': 'Alta',
      'urgencyColor': AppColors.errorRed,
      'assignedTo': null, // Name of employee or null
      'assignedAvatar': null,
    },
    {
      'id': 'shift2',
      'time': '14:00 - 22:00',
      'role': 'Reponedor/a',
      'location': 'Almacén',
      'urgency': 'Media',
      'urgencyColor': AppColors.warningOrange,
      'assignedTo': null,
      'assignedAvatar': null,
    },
  ];

  final List<Map<String, dynamic>> employees = [
    {'name': 'Ana G.', 'avatar': 'assets/avatar1.png', 'available': true},
    {'name': 'Carlos M.', 'avatar': 'assets/avatar2.png', 'available': true},
    {'name': 'Lucía R.', 'avatar': 'assets/avatar3.png', 'available': false},
    {'name': 'Pedro S.', 'avatar': 'assets/avatar4.png', 'available': true},
  ];

  bool _isEmployeeAssigned(String employeeName) {
    return shifts.any((shift) => shift['assignedTo'] == employeeName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Light background
      appBar: AppBar(
        title: const Text('Gestión'),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: AppTextStyles.heading3,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCalendarHeader(),
            const SizedBox(height: 24),
            _buildWeekStrip(),
            const SizedBox(height: 32),

            // Header with simple instruction
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Turnos Vacantes', style: AppTextStyles.heading3),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.lavenderVeil,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.touch_app,
                        size: 14,
                        color: AppColors.mediumSlateBlue,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Arrastra para asignar',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.mediumSlateBlue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Shift Cards (DragTargets)
            ...shifts.map((shift) => _buildShiftTarget(shift)),

            const SizedBox(height: 32),

            Text('Personal Disponible', style: AppTextStyles.heading3),
            const SizedBox(height: 16),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none, // Allow dragging outside bounds easily
              child: Row(
                children: employees
                    .where((emp) => !_isEmployeeAssigned(emp['name']))
                    .map((emp) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 16),
                        child: Draggable<Map<String, dynamic>>(
                          onDragUpdate: (details) => _checkScroll(details),
                          data: emp,
                          feedback: Material(
                            color: Colors.transparent,
                            child: Opacity(
                              opacity: 0.8,
                              child: _buildAvatarContent(emp, true),
                            ),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.3,
                            child: _buildAvatarContent(emp, true),
                          ),
                          child: _buildAvatarContent(emp, true),
                        ),
                      );
                    })
                    .toList(),
              ),
            ),

            const SizedBox(
              height: 100,
            ), // Bottom padding extra for fab space if needed
          ],
        ),
      ),
    );
  }

  Widget _buildShiftTarget(Map<String, dynamic> shift) {
    bool isAssigned = shift['assignedTo'] != null;

    return DragTarget<Map<String, dynamic>>(
      onWillAcceptWithDetails: (details) =>
          !isAssigned && (details.data['available'] == true),
      onAcceptWithDetails: (details) {
        final data = details.data;
        setState(() {
          shift['assignedTo'] = data['name'];
          shift['assignedAvatar'] = data['avatar'];
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${data['name']} asignado a ${shift['role']}'),
            backgroundColor: AppColors.successGreen,
            behavior: SnackBarBehavior.floating,
          ),
        );
      },
      // Increase hitbox area or visual feedback handling
      builder: (context, candidateData, rejectedData) {
        bool isHovering = candidateData.isNotEmpty;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isAssigned
                ? AppColors.successGreen.withOpacity(0.05)
                : (isHovering ? AppColors.lavenderMist : Colors.white),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: isAssigned
                    ? AppColors.successGreen.withOpacity(0.1)
                    : (isHovering
                          ? AppColors.mediumSlateBlue.withOpacity(0.2)
                          : Colors.black.withOpacity(0.03)),
                blurRadius: isHovering ? 15 : 10,
                offset: const Offset(0, 4),
              ),
            ],
            border: Border.all(
              color: isAssigned
                  ? AppColors.successGreen
                  : (isHovering
                        ? AppColors.mediumSlateBlue
                        : AppColors.lavenderVeil),
              width: isHovering || isAssigned ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        isAssigned ? Icons.check_circle : Icons.access_time,
                        size: 20,
                        color: isAssigned
                            ? AppColors.successGreen
                            : AppColors.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(shift['time'], style: AppTextStyles.heading3),
                    ],
                  ),
                  if (!isAssigned)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: (shift['urgencyColor'] as Color).withOpacity(
                          0.1,
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: (shift['urgencyColor'] as Color).withOpacity(
                            0.3,
                          ),
                        ),
                      ),
                      child: Text(
                        shift['urgency'],
                        style: AppTextStyles.bodySmall.copyWith(
                          color: shift['urgencyColor'],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        shift['role'],
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(shift['location'], style: AppTextStyles.bodySmall),
                    ],
                  ),

                  // Assignment Slot
                  if (isAssigned)
                    _buildAssignedPill(shift['assignedTo'], shift['id'])
                  else
                    _buildEmptySlot(isHovering),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptySlot(bool isHovering) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isHovering
              ? AppColors.mediumSlateBlue
              : Colors.grey.withOpacity(0.3),
          style: BorderStyle.solid,
          width: 2,
        ),
        color: isHovering ? AppColors.white : Colors.transparent,
      ),
      child: Center(
        child: Icon(
          Icons.add,
          color: isHovering
              ? AppColors.mediumSlateBlue
              : Colors.grey.withOpacity(0.3),
        ),
      ),
    );
  }

  Widget _buildAssignedPill(String name, String shiftId) {
    return InkWell(
      onTap: () {
        // Unassign logic
        setState(() {
          final shift = shifts.firstWhere((s) => s['id'] == shiftId);
          shift['assignedTo'] = null;
          shift['assignedAvatar'] = null;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 4),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: AppColors.lavenderMist,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.periwinkle),
              ),
              child: const Icon(
                Icons.person,
                size: 16,
                color: AppColors.mediumSlateBlue,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              name,
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.close, size: 14, color: AppColors.errorRed),
          ],
        ),
      ),
    );
  }

  Widget _buildDraggableAvatar(Map<String, dynamic> emp) {
    if (!emp['available']) {
      // Disabled avatar
      return Opacity(opacity: 0.5, child: _buildAvatarContent(emp, false));
    }

    return Draggable<Map<String, dynamic>>(
      data: emp,
      feedback: Material(
        color: Colors.transparent,
        child: Transform.scale(
          scale: 1.2,
          child: _buildAvatarContent(emp, false),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: _buildAvatarContent(emp, true),
      ),
      child: _buildAvatarContent(emp, true),
    );
  }

  Widget _buildAvatarContent(Map<String, dynamic> emp, bool showStatus) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: AppColors.lavenderMist,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.periwinkle, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.mediumSlateBlue.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.person,
                color: AppColors.mediumSlateBlue,
                size: 30,
              ),
            ),
            if (showStatus)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    color: emp['available']
                        ? AppColors.successGreen
                        : Colors.grey,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Text(emp['name'], style: AppTextStyles.bodySmall),
      ],
    );
  }

  // --- Helper Widgets from previous design ---

  Widget _buildCalendarHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Marzo 2026', style: AppTextStyles.heading2),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.calendar_today,
                size: 16,
                color: AppColors.primaryBlue,
              ),
              const SizedBox(width: 8),
              Text(
                'Semana 12',
                style: AppTextStyles.bodySmall.copyWith(
                  color: AppColors.primaryBlue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWeekStrip() {
    return SizedBox(
      height: 90,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _buildDayCard('Lun', '23', false),
          const SizedBox(width: 12),
          _buildDayCard('Mar', '24', true), // Selector
          const SizedBox(width: 12),
          _buildDayCard('Mié', '25', false),
          const SizedBox(width: 12),
          _buildDayCard('Jue', '26', false),
        ],
      ),
    );
  }

  Widget _buildDayCard(String day, String number, bool isSelected) {
    return Container(
      width: 65,
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primaryBlue : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          if (isSelected)
            BoxShadow(
              color: AppColors.primaryBlue.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          else
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
        ],
        border: isSelected ? null : Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            day,
            style: AppTextStyles.bodySmall.copyWith(
              color: isSelected
                  ? Colors.white.withOpacity(0.8)
                  : AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            number,
            style: AppTextStyles.heading3.copyWith(
              color: isSelected ? Colors.white : AppColors.textPrimary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
