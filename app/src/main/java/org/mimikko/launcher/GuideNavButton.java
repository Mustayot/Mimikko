package org.mimikko.launcher;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;
import android.widget.Button;

import com.android.launcher3.R;

/** Native navigation. Ordinary forms draw a directional affordance without archived images. */
final class GuideNavButton extends Button {
    private final Drawable arrow;
    private final Drawable label;
    private final boolean back;
    private final Paint ink = new Paint(Paint.ANTI_ALIAS_FLAG);

    GuideNavButton(Context context, GuideNavArtwork.Label art, boolean back) {
        super(context);
        this.back = back;
        arrow = art == null ? null
                : context.getDrawable(back ? R.drawable.guide_nav_left : R.drawable.guide_nav_right).mutate();
        label = art == null ? null : context.getDrawable(labelId(art)).mutate();
        ink.setColor(Color.WHITE);
        ink.setStyle(Paint.Style.STROKE);
        ink.setStrokeWidth(3f);
        ink.setStrokeCap(Paint.Cap.ROUND);
    }

    private static int labelId(GuideNavArtwork.Label art) {
        switch (art) {
            case BACK: return R.drawable.guide_nav_back;
            case NEXT: return R.drawable.guide_nav_next;
            case CONFIRM_BACK: return R.drawable.guide_nav_confirm_back;
            case CONFIRM_NEXT: return R.drawable.guide_nav_confirm_next;
            default: throw new AssertionError(art);
        }
    }

    @Override protected void onDraw(Canvas canvas) {
        if (label == null) {
            super.onDraw(canvas);
            drawOrdinaryArrow(canvas);
            return;
        }
        // hv uses an absolute left/back arrow and a right/next arrow. Center the group
        // inside the current hit region, scaling down only if its node becomes too narrow.
        float density = getResources().getDisplayMetrics().density;
        float scale = Math.min(density, Math.min(getWidth() / GuideNavArtwork.WIDTH,
                getHeight() / GuideNavArtwork.ARROW));
        int checkpoint = canvas.save();
        canvas.translate((getWidth() - scale * GuideNavArtwork.WIDTH) / 2,
                (getHeight() - scale * GuideNavArtwork.ARROW) / 2);
        canvas.scale(scale, scale);
        int alpha = isEnabled() ? 255 : 128;
        draw(canvas, arrow, GuideNavArtwork.arrowLeft(back), 0,
                GuideNavArtwork.ARROW, GuideNavArtwork.ARROW, alpha);
        draw(canvas, label, GuideNavArtwork.labelLeft(back),
                (GuideNavArtwork.ARROW - GuideNavArtwork.LABEL_HEIGHT) / 2,
                GuideNavArtwork.LABEL_WIDTH, GuideNavArtwork.LABEL_HEIGHT, alpha);
        canvas.restoreToCount(checkpoint);
    }

    private void drawOrdinaryArrow(Canvas canvas) {
        // Keep the donor's 20 dp directional slot. The native button still draws its
        // translated and scalable label; no historical label or consent art is implied.
        float density = getResources().getDisplayMetrics().density;
        float inset = 8 * density;
        float side = Math.min(GuideNavArtwork.ARROW * density,
                Math.min(getWidth() - 2 * inset, getHeight() - 2 * inset));
        if (side <= 0f) return;
        boolean rtl = getLayoutDirection() == LAYOUT_DIRECTION_RTL;
        boolean left = back != rtl;
        int checkpoint = canvas.save();
        canvas.translate(left ? inset : getWidth() - inset - side, (getHeight() - side) / 2);
        canvas.scale(side / 60f, side / 60f);
        ink.setAlpha(isEnabled() ? 255 : 128);
        // Procedural segmented circle with the original arrow's two horizontal stems.
        for (int i = 0; i < 4; i++) {
            canvas.drawArc(1.5f, 1.5f, 58.5f, 58.5f, -41 + i * 90, 82, false, ink);
        }
        if (!left) canvas.scale(-1, 1, 30f, 30f);
        canvas.drawLine(47, 26, 14, 26, ink);
        canvas.drawLine(14, 26, 25, 15, ink);
        canvas.drawLine(47, 32, 43, 32, ink);
        canvas.drawLine(39, 32, 14, 32, ink);
        canvas.drawLine(14, 32, 25, 43, ink);
        canvas.restoreToCount(checkpoint);
    }

    private static void draw(Canvas canvas, Drawable drawable, float x, float y,
                             float width, float height, int alpha) {
        // Use floating translation to preserve the label's half-dp vertical offset.
        int checkpoint = canvas.save();
        int artWidth = drawable.getIntrinsicWidth();
        int artHeight = drawable.getIntrinsicHeight();
        if (artWidth <= 0 || artHeight <= 0) {
            canvas.restoreToCount(checkpoint);
            return;
        }
        // hv's ImageViews default to FIT_CENTER rather than stretching a label or arrow.
        float fit = Math.min(width / artWidth, height / artHeight);
        canvas.translate(x + (width - fit * artWidth) / 2, y + (height - fit * artHeight) / 2);
        canvas.scale(fit, fit);
        drawable.setBounds(0, 0, artWidth, artHeight);
        drawable.setAlpha(alpha);
        drawable.draw(canvas);
        canvas.restoreToCount(checkpoint);
    }
}
