package org.mimikko.launcher;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.drawable.Drawable;
import android.widget.Button;

import com.android.launcher3.R;

/** Keep the native button's focus, text/accessibility, and hit region; replace only the ink. */
final class GuideNavButton extends Button {
    private final Drawable arrow;
    private final Drawable label;
    private final boolean back;

    GuideNavButton(Context context, GuideNavArtwork.Label art, boolean back) {
        super(context);
        this.back = back;
        arrow = context.getDrawable(back ? R.drawable.guide_nav_left : R.drawable.guide_nav_right).mutate();
        label = context.getDrawable(labelId(art)).mutate();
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
