package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import com.android.launcher3.ba;
import def.bkm;
import java.util.ArrayList;
import java.util.List;

/* loaded from: classes2.dex */
public class SlideBar extends View {
    private int cmG;
    private int cmH;
    private int cmI;
    private boolean cmJ;
    private Rect cmK;
    private a cmL;
    private List<String> cmM;
    private List<String> cmN;
    private ChosenStyle cmO;
    private int index;
    private int padding;
    private Paint paint;
    private int textSize;

    public interface a {
        void a(boolean z, float f);

        List<String> gr(String str);
    }

    public SlideBar(Context context) {
        super(context);
        this.paint = new Paint();
        this.index = -1;
        this.cmG = -16777216;
        this.cmH = -65281;
        this.cmI = -3355444;
        this.cmM = new ArrayList();
        this.cmN = new ArrayList();
        this.cmO = ChosenStyle.DEFAULT;
        init(context, null);
    }

    public SlideBar(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.paint = new Paint();
        this.index = -1;
        this.cmG = -16777216;
        this.cmH = -65281;
        this.cmI = -3355444;
        this.cmM = new ArrayList();
        this.cmN = new ArrayList();
        this.cmO = ChosenStyle.DEFAULT;
        init(context, attributeSet);
    }

    public SlideBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.paint = new Paint();
        this.index = -1;
        this.cmG = -16777216;
        this.cmH = -65281;
        this.cmI = -3355444;
        this.cmM = new ArrayList();
        this.cmN = new ArrayList();
        this.cmO = ChosenStyle.DEFAULT;
        init(context, attributeSet);
    }

    private void init(Context context, AttributeSet attributeSet) {
        this.padding = (int) (getResources().getDisplayMetrics().density * 4.0f);
        this.cmK = new Rect();
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, ba.s.SlideBar);
        try {
            this.padding = obtainStyledAttributes.getDimensionPixelSize(ba.s.SlideBar_slideBar_capital_interval, this.padding);
            this.textSize = obtainStyledAttributes.getDimensionPixelSize(ba.s.SlideBar_android_textSize, (int) TypedValue.applyDimension(2, 16.0f, getResources().getDisplayMetrics()));
            this.cmG = obtainStyledAttributes.getColor(ba.s.SlideBar_android_textColor, -16777216);
            this.cmH = obtainStyledAttributes.getColor(ba.s.SlideBar_slideBar_chooseTextColor, -65281);
            this.cmI = obtainStyledAttributes.getColor(ba.s.SlideBar_slideBar_chooseBackgroundColor, -3355444);
            this.cmO = ChosenStyle.ln(obtainStyledAttributes.getInt(ba.s.SlideBar_slideBar_style, 0));
        } finally {
            obtainStyledAttributes.recycle();
        }
    }

    public void setDefaultColor(int i) {
        this.cmG = i;
    }

    public void setChooseColor(int i) {
        this.cmH = i;
    }

    public void setChooseBacegroundColor(int i) {
        this.cmI = i;
    }

    public void setChooseChosenStyle(ChosenStyle chosenStyle) {
        this.cmO = chosenStyle;
    }

    public void setTextSize(int i) {
        this.textSize = i;
    }

    public List<String> getLetters() {
        return this.cmM;
    }

    public void setLetters(List<String> list) {
        this.cmM = list;
        requestLayout();
    }

    public void setOnTouchLetterChangeListenner(a aVar) {
        this.cmL = aVar;
    }

    public void setHighlightLetters(List<String> list) {
        this.cmN.clear();
        this.cmN.addAll(list);
        invalidate();
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (this.cmM.size() <= 0) {
            return;
        }
        this.paint.setTextSize(this.textSize);
        this.paint.getTextBounds(bkm.dbu, 0, 1, this.cmK);
        setMeasuredDimension(br(i, getPaddingLeft() + this.cmK.width() + this.padding + getPaddingRight()), br(i2, getPaddingTop() + ((this.cmK.height() + this.padding) * this.cmM.size()) + getPaddingBottom()));
    }

    private int br(int i, int i2) {
        int mode = View.MeasureSpec.getMode(i);
        int size = View.MeasureSpec.getSize(i);
        return mode == 1073741824 ? size : mode == Integer.MIN_VALUE ? Math.min(i2, size) : i2;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.cmM.size() <= 0) {
            return;
        }
        int width = getWidth();
        int height = getHeight();
        int size = this.cmM.size();
        int i = height / size;
        if (this.cmJ && this.cmI != 0 && this.cmO != ChosenStyle.NONE) {
            this.paint.setAntiAlias(true);
            this.paint.setColor(this.cmI);
            if (this.cmO == ChosenStyle.CIRCLE) {
                float max = (Math.max(width, i) - Math.min(width, i)) / 2.0f;
                canvas.drawArc(new RectF(max, this.index * i, i + max, (this.index * i) + i), 0.0f, 360.0f, true, this.paint);
            } else if (this.cmO == ChosenStyle.STRETCH) {
                canvas.drawArc(new RectF(0.0f, 0.0f, width, this.index * i), 0.0f, 360.0f, true, this.paint);
            } else {
                float f = width;
                canvas.drawArc(new RectF(0.0f, 0.0f, f, i), 180.0f, 180.0f, true, this.paint);
                canvas.drawRect(new RectF(0.0f, i / 2, f, height - r2), this.paint);
                canvas.drawArc(new RectF(0.0f, height - i, f, height), 0.0f, 180.0f, true, this.paint);
            }
        }
        for (int i2 = 0; i2 < size; i2++) {
            this.paint.setTypeface(Typeface.DEFAULT);
            this.paint.setTextAlign(Paint.Align.CENTER);
            this.paint.setAntiAlias(true);
            this.paint.setTextSize(this.textSize);
            if (this.cmN.contains(this.cmM.get(i2))) {
                this.paint.setColor(this.cmH);
            } else {
                this.paint.setColor(this.cmG);
            }
            if (this.cmJ) {
                this.paint.setFakeBoldText(true);
            } else {
                this.paint.setFakeBoldText(false);
            }
            canvas.drawText(this.cmM.get(i2), width / 2, (i * r4) - (this.paint.measureText(this.cmM.get(i2)) / 2.0f), this.paint);
            this.paint.reset();
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:29:0x009b, code lost:
    
        return true;
     */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        int y = (int) ((motionEvent.getY() / getHeight()) * this.cmM.size());
        int i = this.index;
        switch (motionEvent.getAction()) {
            case 0:
                this.cmJ = true;
                if (y != i && y >= 0 && y < this.cmM.size()) {
                    this.index = y;
                    if (this.cmL != null) {
                        this.cmL.a(this.cmJ, (y + 0.0f) / this.cmM.size());
                    }
                    invalidate();
                    break;
                }
                break;
            case 1:
                this.cmJ = false;
                if (y >= 0 && y < this.cmM.size() && this.cmL != null) {
                    this.cmL.a(this.cmJ, (y + 0.0f) / this.cmM.size());
                }
                this.index = -1;
                invalidate();
                break;
            case 2:
                this.cmJ = true;
                if (y != i && y >= 0 && y < this.cmM.size()) {
                    this.index = y;
                    if (this.cmL != null) {
                        this.cmL.a(this.cmJ, (y + 0.0f) / this.cmM.size());
                    }
                    invalidate();
                    break;
                }
                break;
        }
    }

    public enum ChosenStyle {
        DEFAULT(0),
        NONE(1),
        CIRCLE(2),
        STRETCH(3);

        int mValue;

        ChosenStyle(int i) {
            this.mValue = i;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static ChosenStyle ln(int i) {
            for (ChosenStyle chosenStyle : values()) {
                if (chosenStyle.mValue == i) {
                    return chosenStyle;
                }
            }
            return DEFAULT;
        }
    }
}
