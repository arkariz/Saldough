import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saldough/core/presentation/layout/shell_nav_layout.dart';

void main() {
  ShellNavPlacement ios(Size size, [EdgeInsets padding = EdgeInsets.zero]) =>
      ShellNavLayout.of(size, padding, platform: TargetPlatform.iOS);
  ShellNavPlacement android(Size size, [EdgeInsets padding = EdgeInsets.zero]) =>
      ShellNavLayout.of(size, padding, platform: TargetPlatform.android);

  group('ShellNavLayout', () {
    test('layar luar Duo (tertutup) dengan strip sistem di kanan: rel kanan', () {
      expect(ios(const Size(466, 678), const EdgeInsets.only(right: 84, top: 20)), ShellNavPlacement.right);
    });

    test('layar dalam Duo terbuka mendatar (book): rel kanan', () {
      expect(ios(const Size(951, 669)), ShellNavPlacement.right);
    });

    test('layar dalam Duo terbuka tegak dan ponsel biasa: bilah bawah', () {
      expect(ios(const Size(669, 951), const EdgeInsets.only(top: 20)), ShellNavPlacement.bottom);
      expect(ios(const Size(390, 844), const EdgeInsets.only(top: 47, bottom: 34)), ShellNavPlacement.bottom);
    });

    test('iPhone biasa mendatar: inset notch bukan strip Duo', () {
      const notch = EdgeInsets.only(left: 59, right: 59, bottom: 21);
      expect(ios(const Size(852, 393), notch), ShellNavPlacement.bottom);
      expect(ios(const Size(956, 440), notch), ShellNavPlacement.bottom);
    });

    test('iPad tegak dan mendatar: bilah bawah', () {
      expect(ios(const Size(744, 1133)), ShellNavPlacement.bottom);
      expect(ios(const Size(1133, 744)), ShellNavPlacement.bottom);
      expect(ios(const Size(1366, 1024)), ShellNavPlacement.bottom);
    });

    test('Android selalu bilah bawah: ponsel mendatar, tablet, layar lipat', () {
      expect(android(const Size(915, 412), const EdgeInsets.only(right: 48)), ShellNavPlacement.bottom);
      expect(android(const Size(960, 600)), ShellNavPlacement.bottom);
      expect(android(const Size(951, 669)), ShellNavPlacement.bottom);
    });
  });
}
