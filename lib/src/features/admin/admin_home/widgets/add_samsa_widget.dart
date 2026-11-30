import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:dasturnomi/src/core/model/samsa_model.dart';

class SamsaItemCard extends StatelessWidget {
  final SamsaModel item;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const SamsaItemCard({
    super.key,
    required this.item,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.brown.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/samsa_pic.png',
                width: 96,
                height: 108,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: Color(0xFF1E1611)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFDFF4E1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_circle, size: 13, color: Color(0xFF288B44)),
                        const SizedBox(width: 4),
                        Text(
                          item.quality,
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Color(0xFF288B44)),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      SvgPicture.asset('assets/icons/onion.svg', width: 14, height: 14),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Ingredients: ${item.ingredients}',
                          style: const TextStyle(fontSize: 12, color: Color(0xFF6B5E55)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      SvgPicture.asset('assets/icons/dough.svg', width: 14, height: 14),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Dough: ${item.dough}',
                          style: const TextStyle(fontSize: 12, color: Color(0xFF6B5E55)),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 8, color: Color(0xFFF0EAE1)),
                  Text(
                    item.price,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF1E1611)),
                  ),
                ],
              ),
            ),
            const VerticalDivider(width: 20, thickness: 1, color: Color(0xFFF0EAE1)),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionIconButton(
                  assetPath: 'assets/icons/edit.svg',
                  bgColor: const Color(0xFFF2F2F2),
                  onTap: onEdit,
                ),
                _ActionIconButton(
                  assetPath: 'assets/icons/delete.svg',
                  bgColor: const Color(0xFFFCE8E8),
                  onTap: onDelete,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionIconButton extends StatelessWidget {
  final String assetPath;
  final Color bgColor;
  final VoidCallback onTap;

  const _ActionIconButton({
    required this.assetPath,
    required this.bgColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 36,
        height: 36,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
        child: SvgPicture.asset(assetPath),
      ),
    );
  }
}