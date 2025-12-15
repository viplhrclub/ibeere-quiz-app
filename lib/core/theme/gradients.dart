import 'package:flutter/material.dart';
import 'package:flutterquiz/core/theme/app_theme.dart';

class IbeereGradients {
  static const LinearGradient pink = LinearGradient(
    colors: IbeereColors.pinkGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purple = LinearGradient(
    colors: IbeereColors.purpleGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient blue = LinearGradient(
    colors: IbeereColors.blueGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient green = LinearGradient(
    colors: IbeereColors.greenGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cyan = LinearGradient(
    colors: IbeereColors.cyanGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient orange = LinearGradient(
    colors: IbeereColors.orangeGradient,
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient custom(List<Color> colors, {
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return LinearGradient(
      colors: colors,
      begin: begin,
      end: end,
    );
  }
}

class IbeereDecorations {
  static BoxDecoration cardGradient(Gradient gradient) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(IbeereBorderRadius.xl),
      boxShadow: const [IbeereShadows.md],
    );
  }

  static BoxDecoration cardSolid({
    Color color = IbeereColors.surface,
    double borderRadius = IbeereBorderRadius.xl,
  }) {
    return BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: const [IbeereShadows.md],
    );
  }

  static BoxDecoration buttonGradient(Gradient gradient) {
    return BoxDecoration(
      gradient: gradient,
      borderRadius: BorderRadius.circular(IbeereBorderRadius.full),
      boxShadow: [
        BoxShadow(
          color: IbeereColors.primary.withOpacity(0.25),
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  static BoxDecoration avatarFrame({
    List<Color> gradientColors = IbeereColors.pinkGradient,
    double borderWidth = 3,
  }) {
    return BoxDecoration(
      gradient: LinearGradient(
        colors: gradientColors,
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      shape: BoxShape.circle,
      boxShadow: const [IbeereShadows.md],
    );
  }
}
