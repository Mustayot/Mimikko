package com.android.launcher3.shortcuts;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.android.launcher3.Launcher;
import com.android.launcher3.bf;
import com.android.launcher3.graphics.DragPreviewProvider;
import com.android.launcher3.graphics.HolographicOutlineHelper;

/* compiled from: ShortcutDragPreviewProvider.java */
/* loaded from: classes.dex */
public class c extends DragPreviewProvider {
    private final Point ajj;

    public c(View view, Point point) {
        super(view);
        this.ajj = point;
    }

    @Override // com.android.launcher3.graphics.DragPreviewProvider
    public Bitmap createDragOutline(Canvas canvas) {
        Bitmap a = a(canvas, Bitmap.Config.ALPHA_8);
        HolographicOutlineHelper.getInstance(this.mView.getContext()).applyExpensiveOutlineWithBlur(a, canvas);
        canvas.setBitmap(null);
        return a;
    }

    @Override // com.android.launcher3.graphics.DragPreviewProvider
    public Bitmap createDragBitmap(Canvas canvas) {
        Bitmap a = a(canvas, Bitmap.Config.ARGB_8888);
        canvas.setBitmap(null);
        return a;
    }

    private Bitmap a(Canvas canvas, Bitmap.Config config) {
        Drawable background = this.mView.getBackground();
        Rect drawableBounds = getDrawableBounds(background);
        int i = Launcher.S(this.mView.getContext()).gT().vy;
        Bitmap createBitmap = Bitmap.createBitmap(this.blurSizeOutline + i, this.blurSizeOutline + i, config);
        canvas.setBitmap(createBitmap);
        canvas.save();
        canvas.translate(this.blurSizeOutline / 2, this.blurSizeOutline / 2);
        float f = i;
        canvas.scale(f / drawableBounds.width(), f / drawableBounds.height(), 0.0f, 0.0f);
        canvas.translate(drawableBounds.left, drawableBounds.top);
        background.draw(canvas);
        canvas.restore();
        return createBitmap;
    }

    @Override // com.android.launcher3.graphics.DragPreviewProvider
    public float getScaleAndPosition(Bitmap bitmap, int[] iArr) {
        Launcher S = Launcher.S(this.mView.getContext());
        int width = getDrawableBounds(this.mView.getBackground()).width();
        float a = S.jq().a(this.mView, iArr);
        int paddingStart = this.mView.getPaddingStart();
        if (bf.b(this.mView.getResources())) {
            paddingStart = (this.mView.getWidth() - width) - paddingStart;
        }
        float f = width * a;
        iArr[0] = iArr[0] + Math.round((paddingStart * a) + ((f - bitmap.getWidth()) / 2.0f) + this.ajj.x);
        iArr[1] = iArr[1] + Math.round((((a * this.mView.getHeight()) - bitmap.getHeight()) / 2.0f) + this.ajj.y);
        return f / S.gT().vy;
    }
}
