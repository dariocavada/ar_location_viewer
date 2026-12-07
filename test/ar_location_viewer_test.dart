import 'package:ar_location_viewer/ar_location_viewer.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ArMath angle helpers', () {
    test('normalizes degrees to the 0-360 range', () {
      expect(ArMath.normalizeDegree(450), 90);
      expect(ArMath.normalizeDegree(-90), 270);
    });

    test('returns the shortest signed angle delta', () {
      expect(ArMath.deltaAngle(350, 10), -20);
      expect(ArMath.deltaAngle(10, 350), 20);
    });
  });

  group('ArMath camera FOV helpers', () {
    test('derives vertical FOV from the current screen aspect ratio', () {
      final squareVerticalFov =
          ArMath.verticalFovFromAspectRatio(65, 1);
      final landscapeVerticalFov =
          ArMath.verticalFovFromAspectRatio(65, 16 / 9);

      expect(squareVerticalFov, closeTo(65, 0.001));
      expect(landscapeVerticalFov, lessThan(squareVerticalFov));
      expect(landscapeVerticalFov, inInclusiveRange(38, 40));
    });
  });
}
