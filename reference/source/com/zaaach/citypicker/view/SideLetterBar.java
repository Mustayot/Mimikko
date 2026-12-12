package com.zaaach.citypicker.view;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.TextView;
import com.zaaach.citypicker.b;

/* loaded from: classes2.dex */
public class SideLetterBar extends View {
    private static final String[] b = {"定位", "热门", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L", "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"};
    private a dCA;
    private TextView dCB;
    private int dCy;
    private boolean dCz;
    private Paint paint;

    public interface a {
        void onLetterChanged(String str);
    }

    public SideLetterBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.dCy = -1;
        this.paint = new Paint();
        this.dCz = false;
    }

    public SideLetterBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.dCy = -1;
        this.paint = new Paint();
        this.dCz = false;
    }

    public SideLetterBar(Context context) {
        super(context);
        this.dCy = -1;
        this.paint = new Paint();
        this.dCz = false;
    }

    public void setOverlay(TextView textView) {
        this.dCB = textView;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.dCz) {
            canvas.drawColor(0);
        }
        int height = getHeight();
        int width = getWidth();
        int length = height / b.length;
        for (int i = 0; i < b.length; i++) {
            this.paint.setTextSize(getResources().getDimension(b.e.side_letter_bar_letter_size));
            this.paint.setColor(getResources().getColor(b.d.cp_gray));
            this.paint.setAntiAlias(true);
            if (i == this.dCy) {
                this.paint.setColor(getResources().getColor(b.d.cp_gray_deep));
            }
            canvas.drawText(b[i], (width / 2) - (this.paint.measureText(b[i]) / 2.0f), (length * i) + length, this.paint);
            this.paint.reset();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:23:0x0088, code lost:
    
        return true;
     */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        float y = motionEvent.getY();
        int i = this.dCy;
        a aVar = this.dCA;
        int height = (int) ((y / getHeight()) * b.length);
        switch (action) {
            case 0:
                this.dCz = true;
                if (i != height && aVar != null && height >= 0 && height < b.length) {
                    aVar.onLetterChanged(b[height]);
                    this.dCy = height;
                    invalidate();
                    if (this.dCB != null) {
                        this.dCB.setVisibility(0);
                        this.dCB.setText(b[height]);
                        break;
                    }
                }
                break;
            case 1:
                this.dCz = false;
                this.dCy = -1;
                invalidate();
                if (this.dCB != null) {
                    this.dCB.setVisibility(8);
                    break;
                }
                break;
            case 2:
                if (i != height && aVar != null && height >= 0 && height < b.length) {
                    aVar.onLetterChanged(b[height]);
                    this.dCy = height;
                    invalidate();
                    if (this.dCB != null) {
                        this.dCB.setVisibility(0);
                        this.dCB.setText(b[height]);
                        break;
                    }
                }
                break;
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return super.onTouchEvent(motionEvent);
    }

    public void setOnLetterChangedListener(a aVar) {
        this.dCA = aVar;
    }
}
