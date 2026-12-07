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

  group('ArMath radar projection', () {
    test('projects a point straight ahead to the top of radar', () {
      final point = ArMath.projectToRadar(
        targetBearing: 0,
        heading: 0,
        distance: 100,
        maxDistance: 100,
        radius: 50,
      );

      expect(point.x, closeTo(0, 0.0001));
      expect(point.y, closeTo(-50, 0.0001));
    });

    test('projects a point to the left when bearing is left of heading', () {
      final point = ArMath.projectToRadar(
        targetBearing: 0,
        heading: 90,
        distance: 50,
        maxDistance: 100,
        radius: 50,
      );

      expect(point.x, closeTo(-25, 0.0001));
      expect(point.y, closeTo(0, 0.0001));
    });

    test('returns center when radius or max distance are invalid', () {
      final zeroRadius = ArMath.projectToRadar(
        targetBearing: 0,
        heading: 0,
        distance: 100,
        maxDistance: 100,
        radius: 0,
      );
      final zeroDistance = ArMath.projectToRadar(
        targetBearing: 0,
        heading: 0,
        distance: 100,
        maxDistance: 0,
        radius: 50,
      );

      expect(zeroRadius.x, 0);
      expect(zeroRadius.y, 0);
      expect(zeroDistance.x, 0);
      expect(zeroDistance.y, 0);
    });
  });
}
