import 'package:flutter/material.dart';

import '../../../core/constants/colors.dart';
import '../../../core/utils/size_config.dart';

/// One organic decorative blob. [dx]/[dy] position the centre as fractions
/// of the canvas (values beyond 0..1 tuck the blob off the edge); [size] is
/// the logical diameter, measured from the design with the proportionate
/// helpers; [angle] is the rotation in degrees.
class BlobSpec {
  const BlobSpec({
    required this.dx,
    required this.dy,
    required this.size,
    required this.angle,
    required this.color,
    this.peanut = false,
  });

  final double dx;
  final double dy;
  final double size;
  final double angle;
  final Color color;

  // Peanut: two lobes joined by a waist. Otherwise a single bean ellipse.
  final bool peanut;
}

/// Deterministic scatter of bean/peanut shapes — the party mockup's
/// background motif. Rendered by a single CustomPaint so the blobs never
/// add layout or repaint layers of their own.
class PartyBlobs extends StatelessWidget {
  const PartyBlobs({super.key, required this.blobs});

  final List<BlobSpec> blobs;

  static List<BlobSpec> creamField() => [
        BlobSpec(
          dx: 0.1,
          dy: -0.05,
          size: getProportionateScreenWidth(170),
          angle: 24,
          color: AppColors.blobPink.withValues(alpha: 0.55),
          peanut: true,
        ),
        BlobSpec(
          dx: 0.92,
          dy: 0.16,
          size: getProportionateScreenWidth(120),
          angle: -32,
          color: AppColors.violetSoft.withValues(alpha: 0.9),
        ),
        BlobSpec(
          dx: -0.06,
          dy: 0.52,
          size: getProportionateScreenWidth(130),
          angle: 58,
          color: AppColors.blobCream.withValues(alpha: 0.9),
        ),
        BlobSpec(
          dx: 0.88,
          dy: 0.82,
          size: getProportionateScreenWidth(180),
          angle: -12,
          color: AppColors.blobPink.withValues(alpha: 0.5),
          peanut: true,
        ),
        BlobSpec(
          dx: 0.28,
          dy: 1.04,
          size: getProportionateScreenWidth(140),
          angle: 8,
          color: AppColors.violetSoft.withValues(alpha: 0.75),
        ),
      ];

  static List<BlobSpec> violetField() => [
        BlobSpec(
          dx: 0.78,
          dy: -0.07,
          size: getProportionateScreenWidth(190),
          angle: 18,
          color: AppColors.blobViolet.withValues(alpha: 0.38),
          peanut: true,
        ),
        BlobSpec(
          dx: 0.06,
          dy: 0.14,
          size: getProportionateScreenWidth(120),
          angle: -40,
          color: AppColors.blobViolet.withValues(alpha: 0.3),
        ),
        BlobSpec(
          dx: -0.1,
          dy: 0.66,
          size: getProportionateScreenWidth(220),
          angle: 64,
          color: AppColors.blobVioletDeep.withValues(alpha: 0.45),
          peanut: true,
        ),
        BlobSpec(
          dx: 0.9,
          dy: 0.58,
          size: getProportionateScreenWidth(150),
          angle: -20,
          color: AppColors.blobViolet.withValues(alpha: 0.32),
        ),
        BlobSpec(
          dx: 0.35,
          dy: 1.06,
          size: getProportionateScreenWidth(200),
          angle: 10,
          color: AppColors.blobViolet.withValues(alpha: 0.34),
          peanut: true,
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _BlobPainter(blobs: blobs),
      size: Size.infinite,
    );
  }
}

class _BlobPainter extends CustomPainter {
  const _BlobPainter({required this.blobs});

  final List<BlobSpec> blobs;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint();
    for (final BlobSpec blob in blobs) {
      paint.color = blob.color;
      canvas.save();
      canvas.translate(blob.dx * size.width, blob.dy * size.height);
      canvas.rotate(blob.angle * 3.141592653589793 / 180);
      final double r = blob.size / 2;
      final Path path = Path();
      if (blob.peanut) {
        // Two offset lobes joined by a waist read as a peanut/cashew.
        final double lobe = r * 0.62;
        path.addOval(
            Rect.fromCircle(center: Offset(-r * 0.5, 0), radius: lobe));
        path.addOval(
            Rect.fromCircle(center: Offset(r * 0.5, 0), radius: lobe * 0.85));
        path.addRRect(RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset.zero, width: r * 1.1, height: lobe * 1.4),
          Radius.circular(lobe),
        ));
      } else {
        path.addOval(
            Rect.fromCenter(center: Offset.zero, width: r * 2, height: r * 1.55));
      }
      canvas.drawPath(path, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_BlobPainter oldDelegate) => oldDelegate.blobs != blobs;
}
