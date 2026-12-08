import 'package:flutter/material.dart';

/// The freeze: [fill] and [deep] are the disc of a frozen day, [ink] is ice on
/// the surface behind it.
class IceColors extends ThemeExtension<IceColors> {
  const IceColors({required this.fill, required this.deep, required this.ink});

  factory IceColors.of(Brightness brightness) => IceColors(
    fill: const Color(0xFFC9DDF2),
    deep: const Color(0xFF234A72),
    ink: brightness == Brightness.light
        ? const Color(0xFF3F6E9F)
        : const Color(0xFF9CC3EA),
  );

  final Color fill;
  final Color deep;
  final Color ink;

  @override
  IceColors copyWith({Color? fill, Color? deep, Color? ink}) => IceColors(
    fill: fill ?? this.fill,
    deep: deep ?? this.deep,
    ink: ink ?? this.ink,
  );

  @override
  IceColors lerp(IceColors? other, double t) => other == null
      ? this
      : IceColors(
          fill: Color.lerp(fill, other.fill, t)!,
          deep: Color.lerp(deep, other.deep, t)!,
          ink: Color.lerp(ink, other.ink, t)!,
        );
}

extension IceContext on BuildContext {
  IceColors get ice => Theme.of(this).extension<IceColors>()!;
}
