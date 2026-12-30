import 'package:material_ui/material_ui.dart';

class ShirtImage extends StatelessWidget {
  const ShirtImage({super.key, required this.color, this.iconSize = 80});

  final Color color;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    final bool isLight = color.computeLuminance() > 0.6;
    return Container(
      color: const Color(0xFFF2F2F2),
      alignment: Alignment.center,
      child: Icon(
        Icons.checkroom,
        size: iconSize,
        color: color,
        shadows: isLight
            ? const [Shadow(color: Colors.black26, blurRadius: 6)]
            : null,
      ),
    );
  }
}
