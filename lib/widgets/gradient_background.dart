import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;
  final List<Color>? colors;

  const GradientBackground({
    super.key,
    required this.child,
    this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors ?? [
            const Color(0xFF44CDDE), // Python projesindeki #44cdde
            const Color(0xFF20A2AB), // Python projesindeki #20a2ab
            const Color(0xFF129196), // Python projesindeki #129196
          ],
        ),
      ),
      child: child,
    );
  }
}
