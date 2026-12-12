package org.mimikko.launcher.companion;

import android.graphics.Canvas;
import android.graphics.Paint;

import org.mimikko.launcher.companion.ReactionController.Frame;
import org.mimikko.launcher.companion.ReactionController.Hit;

/** Source geometry only. The View owns Canvas access; no surface or textures survive a draw. */
final class BirdRenderer {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final FigurePose pose = new FigurePose();

    Hit hit(int width, int height, Frame frame, float x, float y) {
        pose.update(width, height, frame);
        return pose.hit(x, y);
    }

    void draw(Canvas canvas, int width, int height, Frame frame,
            boolean owl, boolean cape, boolean alternate, boolean decorated) {
        pose.update(width, height, frame);
        canvas.save();
        float cx = width / 2f;
        float cy = height / 2f;
        paint.setColor(0x22472F45);
        canvas.drawOval(cx - 42 * pose.scale, cy + 74 * pose.scale,
                cx + 42 * pose.scale, cy + 82 * pose.scale, paint);
        canvas.translate(pose.x, pose.y);
        canvas.scale(pose.scale, pose.scale);
        paint.setColor(0xFFF4A55E);
        canvas.drawOval(-24, 67, -4, 77, paint);
        canvas.drawOval(4, 67, 24, 77, paint);
        paint.setColor(alternate ? 0xFF296973 : 0xFF783759);
        canvas.drawCircle(0, FigurePose.BODY_Y, FigurePose.BODY_RADIUS, paint);
        canvas.drawCircle(0, FigurePose.HEAD_Y, FigurePose.HEAD_RADIUS, paint);
        if (owl) {
            // Feather tufts are decorative, not new touch targets.
            for (int side = -1; side <= 1; side += 2) {
                float x = side * 24;
                canvas.drawOval(x - 8, -71, x + 8, -41, paint);
            }
        }
        paint.setColor(0xFFFFEDCB);
        canvas.drawOval(-24, 13, 24, 66, paint);
        canvas.drawCircle(-12, -32, 17, paint);
        canvas.drawCircle(12, -32, 17, paint);
        paint.setColor(0xFF34293C);
        float eye = frame.sleeping ? 1 : (owl ? 9 : 5);
        float flap = frame.movement * 10;
        float radius = owl && !frame.sleeping ? 8 : 4;
        for (int side = -1; side <= 1; side += 2) {
            float x = side * 13;
            canvas.drawOval(x - radius, -34 - eye, x + radius, -34 + eye, paint);
        }
        if (owl && !frame.sleeping) {
            paint.setColor(0xFFFFFFFF);
            canvas.drawCircle(-15, -37, 2 + frame.movement, paint);
            canvas.drawCircle(11, -37, 2 + frame.movement, paint);
        }
        paint.setColor(0xFFF4A55E);
        canvas.drawOval(-7, -26, 7, frame.mouthOpen ? -10 : -21, paint);
        paint.setColor(alternate ? 0xFF9BDAC8 : 0xFFEC8491);
        if (cape) {
            canvas.drawOval(-40, -4, 40, 46 - flap, paint);
            paint.setColor(0xFFFFEDCB);
            canvas.drawOval(-26, -1, 26, 16, paint);
            paint.setColor(0xFFE3A540);
            canvas.drawCircle(0, 13, 6, paint);
        } else {
            canvas.drawRoundRect(-30, -5, 30, 6, 5, 5, paint);
            canvas.drawRoundRect(9, 2, 19 + flap, 25, 4, 4, paint);
        }
        if (decorated) {
            paint.setColor(0xFFFFD360);
            canvas.save();
            canvas.rotate(-30, -14, 8);
            canvas.drawOval(-20, -3, -8, 19, paint);
            paint.setColor(0xFF78432F);
            paint.setStrokeWidth(1.5f);
            canvas.drawLine(-14, 2, -14, 21, paint);
            canvas.restore();
        }
        canvas.restore();
    }
}
