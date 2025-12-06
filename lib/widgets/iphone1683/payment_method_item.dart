import 'package:flutter/material.dart';

class PaymentMethodItem extends StatelessWidget {
  final String id;
  final String label;
  final String icon;
  final bool isSelected;
  final ValueChanged<String?> onChanged;

  const PaymentMethodItem({
    super.key,
    required this.id,
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(id),
      child: Row(
        children: [
          Radio<String>(
            value: id,
            groupValue: isSelected ? id : null,
            onChanged: onChanged,
            activeColor: Theme.of(context).primaryColor,
          ),
          const SizedBox(width: 10),
          Image.network(
            icon,
            width: 25,
            height: 25,
          ),
          const SizedBox(width: 10),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Color(0xFF141414),
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }
}
