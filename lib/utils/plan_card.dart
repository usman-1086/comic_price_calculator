import 'package:flutter/material.dart';

class PlanCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String planId;
  final String selectedPlan;
  final String? badgeText;
  final VoidCallback onTap;

  const PlanCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.planId,
    required this.selectedPlan,
    this.badgeText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = selectedPlan == planId;

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isLight ? Colors.white : const Color(0xFF1E1E1E),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? theme.colorScheme.primary
                : (isLight ? Colors.grey.shade200 : Colors.transparent),
            width: 2,
          ),
          boxShadow: isLight
              ? [
            BoxShadow(
              color: Colors.black.withOpacity(isSelected ? 0.06 : 0.02),
              blurRadius: 8,
              offset: const Offset(0, 2),
            )
          ]
              : null,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        color: theme.colorScheme.onSurface,
                        fontSize: 16,
                        fontWeight: FontWeight.bold
                    ),
                  ),
                  const SizedBox(height: 4),

                  Text(
                    subtitle,
                    style: TextStyle(
                        color: isLight ? Colors.black54 : Colors.grey[400],
                        fontSize: 13
                    ),
                  ),
                ],
              ),
            ),

            if (badgeText != null)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: badgeText == 'FREE'
                      ? (isLight ? Colors.grey.shade100 : Colors.black)
                      : const Color(0xFFFF4D4D),
                  borderRadius: BorderRadius.circular(12),
                  border: badgeText == 'FREE' && isLight
                      ? Border.all(color: Colors.grey.shade300)
                      : null,
                ),
                child: Text(
                  badgeText!,
                  style: TextStyle(
                      color: badgeText == 'FREE' && isLight
                          ? theme.colorScheme.primary
                          : Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}