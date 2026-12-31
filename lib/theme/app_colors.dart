import 'package:flutter/material.dart';

const kTrack = Color(0xFF1B49D8);
const kBib = Color(0xFFFFC933);
const kInk = Color(0xFF0B1220);
const kLaneLine = Color(0x47FFFFFF);
const kTrackDeep = Color(0xFF0F2F96);
const kTrackSoft = Color(0xFFDCE5FF);
const kTartan = Color(0xFFA93A1E);
const kTartanDeep = Color(0xFF7F2A14);
const kTartanSoft = Color(0xFFFFE1D8);
const kLeaf = Color(0xFF0B5F43);
const kLeafDeep = Color(0xFF07432F);
const kLeafSoft = Color(0xFFCFEFE2);
const kClub = Color(0xFF6A2C70);
const kClubDeep = Color(0xFF4B1D50);
const kClubSoft = Color(0xFFF3DDF5);
const kBibDeep = Color(0xFFE3AE16);
const kBibSoft = Color(0xFF3B2E00);

@immutable
class GymColors extends ThemeExtension<GymColors> {
  const GymColors({
    required this.pageBg,
    required this.bg,
    required this.bgRaised,
    required this.bgRaised2,
    required this.border,
    required this.navBg,
    required this.text,
    required this.textSecondary,
    required this.textTertiary,
    required this.ember,
    required this.emberDeep,
    required this.onEmber,
    required this.emberSoft,
    required this.emberShadow,
    required this.accent,
    required this.accentSoft,
    required this.brass,
    required this.sage,
    required this.sageSoft,
    required this.mutedFill,
    required this.heatEmpty,
    required this.info,
    required this.warn,
    required this.danger,
  });

  final Color pageBg;
  final Color bg;
  final Color bgRaised;
  final Color bgRaised2;
  final Color border;
  final Color navBg;
  final Color text;
  final Color textSecondary;
  final Color textTertiary;
  final Color ember;
  final Color emberDeep;
  final Color onEmber;
  final Color emberSoft;
  final Color emberShadow;
  final Color accent;
  final Color accentSoft;
  final Color brass;
  final Color sage;
  final Color sageSoft;
  final Color mutedFill;
  final Color heatEmpty;
  final Color info;
  final Color warn;
  final Color danger;

  static const dark = GymColors(
    pageBg: Color(0xFF0B1220),
    bg: Color(0xFF0B1220),
    bgRaised: Color(0xFF151F31),
    bgRaised2: Color(0xFF212D44),
    border: Color(0xFF33415C),
    navBg: Color(0xE60B1220),
    text: Color(0xFFF4F7FF),
    textSecondary: Color(0xFFA6B2C8),
    textTertiary: Color(0xFF7887A3),
    ember: Color(0xFFFFC933),
    emberDeep: Color(0xFFE5AE12),
    onEmber: Color(0xFF0B1220),
    emberSoft: Color(0x26FFC933),
    emberShadow: Color(0x80000000),
    accent: Color(0xFF86ABFF),
    accentSoft: Color(0x2986ABFF),
    brass: Color(0xFFFFC933),
    sage: Color(0xFF58C48A),
    sageSoft: Color(0x2958C48A),
    mutedFill: Color(0xFF1D283C),
    heatEmpty: Color(0xFF1B2639),
    info: Color(0xFF5CC8D9),
    warn: Color(0xFFFF9F5A),
    danger: Color(0xFFFF6B6B),
  );

  static const amoled = GymColors(
    pageBg: Color(0xFF000000),
    bg: Color(0xFF000000),
    bgRaised: Color(0xFF0F1624),
    bgRaised2: Color(0xFF1A2436),
    border: Color(0xFF2A364D),
    navBg: Color(0xE6000000),
    text: Color(0xFFF4F7FF),
    textSecondary: Color(0xFFA6B2C8),
    textTertiary: Color(0xFF7887A3),
    ember: Color(0xFFFFC933),
    emberDeep: Color(0xFFE5AE12),
    onEmber: Color(0xFF000000),
    emberSoft: Color(0x26FFC933),
    emberShadow: Color(0x80000000),
    accent: Color(0xFF86ABFF),
    accentSoft: Color(0x2986ABFF),
    brass: Color(0xFFFFC933),
    sage: Color(0xFF58C48A),
    sageSoft: Color(0x2958C48A),
    mutedFill: Color(0xFF161F30),
    heatEmpty: Color(0xFF131B2A),
    info: Color(0xFF5CC8D9),
    warn: Color(0xFFFF9F5A),
    danger: Color(0xFFFF6B6B),
  );

  static const light = GymColors(
    pageBg: Color(0xFFFFFFFF),
    bg: Color(0xFFEEF2F9),
    bgRaised: Color(0xFFFFFFFF),
    bgRaised2: Color(0xFFE1E8F4),
    border: Color(0xFFCDD7E7),
    navBg: Color(0xF2FFFFFF),
    text: Color(0xFF0B1220),
    textSecondary: Color(0xFF475570),
    textTertiary: Color(0xFF5A6880),
    ember: Color(0xFF1B49D8),
    emberDeep: Color(0xFF12349F),
    onEmber: Color(0xFFFFFFFF),
    emberSoft: Color(0x1A1B49D8),
    emberShadow: Color(0x1F0B1220),
    accent: Color(0xFF1B49D8),
    accentSoft: Color(0x1F1B49D8),
    brass: Color(0xFF8A5A00),
    sage: Color(0xFF14734A),
    sageSoft: Color(0x1F14734A),
    mutedFill: Color(0xFFE4EAF5),
    heatEmpty: Color(0xFFDFE6F2),
    info: Color(0xFF0B7285),
    warn: Color(0xFFA8500A),
    danger: Color(0xFFC92A3A),
  );

  @override
  GymColors copyWith({
    Color? pageBg,
    Color? bg,
    Color? bgRaised,
    Color? bgRaised2,
    Color? border,
    Color? navBg,
    Color? text,
    Color? textSecondary,
    Color? textTertiary,
    Color? ember,
    Color? emberDeep,
    Color? onEmber,
    Color? emberSoft,
    Color? emberShadow,
    Color? accent,
    Color? accentSoft,
    Color? brass,
    Color? sage,
    Color? sageSoft,
    Color? mutedFill,
    Color? heatEmpty,
    Color? info,
    Color? warn,
    Color? danger,
  }) {
    return GymColors(
      pageBg: pageBg ?? this.pageBg,
      bg: bg ?? this.bg,
      bgRaised: bgRaised ?? this.bgRaised,
      bgRaised2: bgRaised2 ?? this.bgRaised2,
      border: border ?? this.border,
      navBg: navBg ?? this.navBg,
      text: text ?? this.text,
      textSecondary: textSecondary ?? this.textSecondary,
      textTertiary: textTertiary ?? this.textTertiary,
      ember: ember ?? this.ember,
      emberDeep: emberDeep ?? this.emberDeep,
      onEmber: onEmber ?? this.onEmber,
      emberSoft: emberSoft ?? this.emberSoft,
      emberShadow: emberShadow ?? this.emberShadow,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      brass: brass ?? this.brass,
      sage: sage ?? this.sage,
      sageSoft: sageSoft ?? this.sageSoft,
      mutedFill: mutedFill ?? this.mutedFill,
      heatEmpty: heatEmpty ?? this.heatEmpty,
      info: info ?? this.info,
      warn: warn ?? this.warn,
      danger: danger ?? this.danger,
    );
  }

  @override
  GymColors lerp(GymColors? other, double t) {
    if (other == null) return this;
    Color c(Color a, Color b) => Color.lerp(a, b, t)!;
    return GymColors(
      pageBg: c(pageBg, other.pageBg),
      bg: c(bg, other.bg),
      bgRaised: c(bgRaised, other.bgRaised),
      bgRaised2: c(bgRaised2, other.bgRaised2),
      border: c(border, other.border),
      navBg: c(navBg, other.navBg),
      text: c(text, other.text),
      textSecondary: c(textSecondary, other.textSecondary),
      textTertiary: c(textTertiary, other.textTertiary),
      ember: c(ember, other.ember),
      emberDeep: c(emberDeep, other.emberDeep),
      onEmber: c(onEmber, other.onEmber),
      emberSoft: c(emberSoft, other.emberSoft),
      emberShadow: c(emberShadow, other.emberShadow),
      accent: c(accent, other.accent),
      accentSoft: c(accentSoft, other.accentSoft),
      brass: c(brass, other.brass),
      sage: c(sage, other.sage),
      sageSoft: c(sageSoft, other.sageSoft),
      mutedFill: c(mutedFill, other.mutedFill),
      heatEmpty: c(heatEmpty, other.heatEmpty),
      info: c(info, other.info),
      warn: c(warn, other.warn),
      danger: c(danger, other.danger),
    );
  }
}

extension GymColorsX on BuildContext {
  GymColors get gc => Theme.of(this).extension<GymColors>()!;
}

extension LookColors on GymColors {
  bool get bright => bg.computeLuminance() > 0.4;
  Color get go => kBib;
  Color get onGo => kInk;
  Color get liftLine => accent;
  Color get liftOpen => bright ? const Color(0xFFC5D3F3) : bgRaised2;
  Color get runLine => kBib;
  Color get runOpen => bright ? const Color(0xFFFFFFFF) : bgRaised2;
  Color? get runEdge => bright ? kInk : null;
  Color get iconSolid => bright ? kTrack : kBib;
  Color get barBg => bright ? const Color(0xFFFFFFFF) : (bg == const Color(0xFF000000) ? const Color(0xFF0B111C) : const Color(0xFF101A2B));
}
