import 'package:flutter/material.dart';
import '../config/theme.dart';

/// Botón elegante de LuxJewels: pastilla con degradado dorado,
/// sombra suave y soporte para ícono / estado de carga.
///
/// Variante `outlined: true` → botón secundario (borde dorado, fondo
/// transparente) para acciones menos prioritarias.
class GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool isLoading;
  final bool outlined;
  final double height;

  const GoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.outlined = false,
    this.height = 52,
  });

  @override
  Widget build(BuildContext context) {
    final bool disabled = onPressed == null || isLoading;
    final Color textColor = outlined ? AppTheme.accentDark : Colors.white;

    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(height / 2),
        gradient: outlined || disabled
            ? null
            : const LinearGradient(
                colors: [Color(0xFFFFC94D), Color(0xFFD89000)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
        color: outlined
            ? Colors.transparent
            : (disabled ? Colors.grey.shade300 : null),
        border: outlined
            ? Border.all(color: AppTheme.primaryColor, width: 1.4)
            : null,
        boxShadow: (outlined || disabled)
            ? []
            : [
                BoxShadow(
                  color: AppTheme.primaryColor.withValues(alpha: 0.35),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(height / 2),
        child: InkWell(
          borderRadius: BorderRadius.circular(height / 2),
          onTap: disabled ? null : onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: isLoading
                  ? [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: disabled ? Colors.grey.shade600 : textColor,
                        ),
                      ),
                    ]
                  : [
                      if (icon != null) ...[
                        Icon(icon,
                            size: 18,
                            color: disabled ? Colors.grey.shade600 : textColor),
                        const SizedBox(width: 8),
                      ],
                      Flexible(
                        child: Text(
                          label,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: disabled ? Colors.grey.shade600 : textColor,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                            letterSpacing: 0.6,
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
}
