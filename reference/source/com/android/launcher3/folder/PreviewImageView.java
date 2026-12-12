package com.android.launcher3.folder;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.view.View;
import android.widget.ImageView;
import com.android.launcher3.Launcher;
import com.android.launcher3.ba;
import com.android.launcher3.dragndrop.DragLayer;

/* loaded from: classes.dex */
public class PreviewImageView extends ImageView {
    private final DragLayer abk;
    private Bitmap mBitmap;
    private Canvas mCanvas;
    private final Rect mTempRect;

    public PreviewImageView(DragLayer dragLayer) {
        super(dragLayer.getContext());
        this.mTempRect = new Rect();
        this.abk = dragLayer;
    }

    public void M(View view) {
        DragLayer.LayoutParams layoutParams;
        int measuredWidth = view.getMeasuredWidth();
        int measuredHeight = view.getMeasuredHeight();
        if (this.mBitmap == null || this.mBitmap.getWidth() != measuredWidth || this.mBitmap.getHeight() != measuredHeight) {
            this.mBitmap = Bitmap.createBitmap(measuredWidth, measuredHeight, Bitmap.Config.ARGB_8888);
            this.mCanvas = new Canvas(this.mBitmap);
        }
        if (getLayoutParams() instanceof DragLayer.LayoutParams) {
            layoutParams = (DragLayer.LayoutParams) getLayoutParams();
        } else {
            layoutParams = new DragLayer.LayoutParams(measuredWidth, measuredHeight);
        }
        float a = this.abk.a(view, this.mTempRect);
        layoutParams.VK = true;
        layoutParams.x = this.mTempRect.left;
        layoutParams.y = this.mTempRect.top;
        layoutParams.width = (int) (measuredWidth * a);
        layoutParams.height = (int) (a * measuredHeight);
        this.mCanvas.drawColor(0, PorterDuff.Mode.CLEAR);
        view.draw(this.mCanvas);
        setImageBitmap(this.mBitmap);
        qP();
        this.abk.addView(this, layoutParams);
    }

    public void qP() {
        if (this.abk.indexOfChild(this) != -1) {
            this.abk.removeView(this);
        }
    }

    public static PreviewImageView aB(Context context) {
        DragLayer jq = Launcher.S(context).jq();
        PreviewImageView previewImageView = (PreviewImageView) jq.getTag(ba.j.preview_image_id);
        if (previewImageView != null) {
            return previewImageView;
        }
        PreviewImageView previewImageView2 = new PreviewImageView(jq);
        jq.setTag(ba.j.preview_image_id, previewImageView2);
        return previewImageView2;
    }
}
