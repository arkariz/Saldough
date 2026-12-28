import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Di mana navigasi utama ditaruh.
enum ShellNavPlacement {
  /// Bilah di bawah layar (ponsel biasa, layar dalam iPhone Duo terbuka tegak).
  bottom,

  /// Rel vertikal di tepi kanan: layar luar Duo (tertutup) dan layar dalam
  /// terbuka mendatar (book), tempat kosong yang tersisa di sisi kanan.
  right;

  /// Apakah navigasinya rel samping.
  bool get isSide => this != bottom;
}

/// Menentukan [ShellNavPlacement] dari layar yang sedang menyala.
///
/// Rel samping khusus iPhone Duo. Duo hanya menyalakan satu layar, jadi
/// ukuran dan area aman layar itu sudah menggambarkan posturnya tanpa kode
/// native:
/// - tertutup (layar luar, tegak): ada strip sistem kosong di kanan (jam,
///   sinyal, kamera) -> rel menempati strip itu;
/// - terbuka mendatar / book: rel di kanan;
/// - terbuka tegak: bilah di bawah.
///
/// Perangkat lain selalu memakai bilah bawah, termasuk ponsel yang diputar
/// mendatar (sisi pendek di bawah [innerMinShortSide], inset notch bukan strip)
/// dan iPad (sisi pendek mulai [innerMaxShortSide]).
abstract final class ShellNavLayout {
  /// Sisi pendek minimum (dp) layar dalam Duo; ponsel biasa di bawahnya.
  static const double innerMinShortSide = 600;

  /// Batas atas (dp, eksklusif) sisi pendek layar dalam Duo; iPad mulai 744.
  static const double innerMaxShortSide = 720;

  /// Inset kanan minimum (dp) yang dianggap strip sistem layar luar Duo.
  static const double stripMinInset = 48;

  /// Apakah layar tegak [size] dengan [padding] menyisakan strip sistem di
  /// kanan. Layar mendatar tidak dihitung: inset kanannya milik notch.
  static bool hasRightStrip(Size size, EdgeInsets padding) =>
      size.height > size.width && padding.right >= stripMinInset;

  /// Apakah [size] seukuran layar dalam Duo yang terbuka mendatar.
  static bool isInnerLandscape(Size size) =>
      size.width > size.height && size.height >= innerMinShortSide && size.height < innerMaxShortSide;

  /// Penempatan navigasi untuk [size] dan [padding] area aman di [platform].
  static ShellNavPlacement of(Size size, EdgeInsets padding, {required TargetPlatform platform}) =>
      platform == TargetPlatform.iOS && (isInnerLandscape(size) || hasRightStrip(size, padding))
      ? ShellNavPlacement.right
      : ShellNavPlacement.bottom;

  /// Penempatan untuk [context].
  static ShellNavPlacement placementOf(BuildContext context) =>
      of(MediaQuery.sizeOf(context), MediaQuery.paddingOf(context), platform: defaultTargetPlatform);
}
