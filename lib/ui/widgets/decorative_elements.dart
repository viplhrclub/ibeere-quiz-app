import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutterquiz/core/theme/app_theme.dart';

class DecorativeShape extends StatelessWidget {
  final ShapeType type;
  final Color color;
  final double size;
  final double rotation;

  const DecorativeShape({
    super.key,
    required this.type,
    required this.color,
    this.size = 20,
    this.rotation = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: rotation * math.pi / 180,
      child: CustomPaint(
        size: Size(size, size),
        painter: _ShapePainter(type: type, color: color),
      ),
    );
  }
}

enum ShapeType {
  diamond,
  circle,
  triangle,
  square,
}

class _ShapePainter extends CustomPainter {
  final ShapeType type;
  final Color color;

  _ShapePainter({required this.type, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    switch (type) {
      case ShapeType.diamond:
        final path = Path()
          ..moveTo(size.width / 2, 0)
          ..lineTo(size.width, size.height / 2)
          ..lineTo(size.width / 2, size.height)
          ..lineTo(0, size.height / 2)
          ..close();
        canvas.drawPath(path, paint);
        break;
      case ShapeType.circle:
        canvas.drawCircle(
          Offset(size.width / 2, size.height / 2),
          size.width / 2,
          paint,
        );
        break;
      case ShapeType.triangle:
        final path = Path()
          ..moveTo(size.width / 2, 0)
          ..lineTo(size.width, size.height)
          ..lineTo(0, size.height)
          ..close();
        canvas.drawPath(path, paint);
        break;
      case ShapeType.square:
        canvas.drawRect(
          Rect.fromLTWH(0, 0, size.width, size.height),
          paint,
        );
        break;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ConfettiBackground extends StatelessWidget {
  final Widget child;
  final int shapeCount;

  const ConfettiBackground({
    super.key,
    required this.child,
    this.shapeCount = 20,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;
    final random = math.Random(42);

    return Stack(
      children: [
        ...List.generate(shapeCount, (index) {
          final shapes = [
            ShapeType.diamond,
            ShapeType.circle,
            ShapeType.triangle,
          ];
          final colors = [
            IbeereColors.primary.withOpacity(0.15),
            IbeereColors.secondary.withOpacity(0.15),
            IbeereColors.info.withOpacity(0.15),
            IbeereColors.success.withOpacity(0.15),
            IbeereColors.warning.withOpacity(0.15),
          ];

          return Positioned(
            left: random.nextDouble() * screenSize.width,
            top: random.nextDouble() * screenSize.height,
            child: DecorativeShape(
              type: shapes[random.nextInt(shapes.length)],
              color: colors[random.nextInt(colors.length)],
              size: 8 + random.nextDouble() * 16,
              rotation: random.nextDouble() * 360,
            ),
          );
        }),
        child,
      ],
    );
  }
}

class GradientAvatar extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final List<Color> gradientColors;
  final double borderWidth;

  const GradientAvatar({
    super.key,
    this.imageUrl,
    this.size = 80,
    this.gradientColors = IbeereColors.pinkGradient,
    this.borderWidth = 3,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: BoxShape.circle,
        boxShadow: const [IbeereShadows.md],
      ),
      padding: EdgeInsets.all(borderWidth),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: IbeereColors.surface,
          image: imageUrl != null
              ? DecorationImage(
                  image: NetworkImage(imageUrl!),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: imageUrl == null
            ? Icon(
                Icons.person,
                size: size * 0.5,
                color: IbeereColors.gray400,
              )
            : null,
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Gradient gradient;
  final double height;
  final double? width;
  final TextStyle? textStyle;

  const GradientButton({
    super.key,
    required this.text,
    this.onPressed,
    this.gradient = const LinearGradient(
      colors: IbeereColors.pinkGradient,
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    ),
    this.height = 52,
    this.width,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(IbeereBorderRadius.full),
        boxShadow: [
          BoxShadow(
            color: IbeereColors.primary.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(IbeereBorderRadius.full),
          child: Center(
            child: Text(
              text,
              style: textStyle ??
                  const TextStyle(
                    color: Colors.white,
                    fontSize: IbeereTypography.base,
                    fontWeight: IbeereTypography.semibold,
                    fontFamily: IbeereTypography.fontFamily,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

class GradientCard extends StatelessWidget {
  final Widget child;
  final Gradient gradient;
  final double borderRadius;
  final EdgeInsets padding;

  const GradientCard({
    super.key,
    required this.child,
    required this.gradient,
    this.borderRadius = IbeereBorderRadius.xl,
    this.padding = const EdgeInsets.all(IbeereSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: const [IbeereShadows.md],
      ),
      padding: padding,
      child: child,
    );
  }
}
