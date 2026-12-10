import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// "-  2  +" şeklinde adet seçici.
class QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback? onDecrease;
  final VoidCallback? onIncrease;
  final bool compact;

  const QuantitySelector({
    super.key,
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final double iconSize = compact ? 18 : 22;
    final BoxConstraints buttonSize = BoxConstraints.tightFor(
      width: compact ? 32 : 44,
      height: compact ? 32 : 52,
    );

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppTheme.border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: 'Azalt',
            constraints: buttonSize,
            padding: EdgeInsets.zero,
            iconSize: iconSize,
            onPressed: onDecrease,
            icon: const Icon(Icons.remove),
          ),
          SizedBox(
            width: compact ? 20 : 28,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: compact ? 14 : 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          IconButton(
            tooltip: 'Artır',
            constraints: buttonSize,
            padding: EdgeInsets.zero,
            iconSize: iconSize,
            onPressed: onIncrease,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
