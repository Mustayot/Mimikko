package com.aigestudio.wheelpicker;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Handler;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.widget.Scroller;
import com.aigestudio.wheelpicker.d;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class WheelPicker extends View implements com.aigestudio.wheelpicker.b, c, Runnable {
    public static final int ALIGN_CENTER = 0;
    public static final int ALIGN_LEFT = 1;
    public static final int ALIGN_RIGHT = 2;
    public static final int SCROLL_STATE_DRAGGING = 1;
    public static final int SCROLL_STATE_IDLE = 0;
    private static final String TAG = "WheelPicker";
    public static final int cR = 2;
    private VelocityTracker cS;
    private a cT;
    private b cU;
    private Rect cV;
    private Rect cW;
    private Rect cX;
    private Rect cY;
    private Camera cZ;
    private int dA;
    private int dB;
    private int dC;
    private int dD;
    private int dE;
    private int dF;
    private int dG;
    private int dH;
    private boolean dI;
    private boolean dJ;
    private boolean dK;
    private boolean dL;
    private boolean dM;
    private boolean dN;
    private boolean dO;
    private boolean dP;
    private boolean dQ;
    private Matrix da;
    private Matrix dc;
    private String dd;
    private int de;
    private int df;
    private int dg;
    private int dh;
    private int di;
    private int dj;
    private int dk;
    private int dl;
    private int dm;

    /* renamed from: do, reason: not valid java name */
    private int f0do;
    private int dp;
    private int dq;
    private int dt;
    private int du;
    private int dv;
    private int dw;
    private int dx;
    private int dy;
    private int dz;
    private List mData;
    private final Handler mHandler;
    private int mIndicatorColor;
    private int mMaximumVelocity;
    private int mMinimumVelocity;
    private Paint mPaint;
    private Scroller mScroller;
    private int mTouchSlop;

    public interface a {
        void onItemSelected(WheelPicker wheelPicker, Object obj, int i);
    }

    public interface b {
        void p(int i);

        void q(int i);

        void r(int i);
    }

    public WheelPicker(Context context) {
        this(context, null);
    }

    public WheelPicker(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.mHandler = new Handler();
        this.mMinimumVelocity = 50;
        this.mMaximumVelocity = 8000;
        this.mTouchSlop = 8;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.g.WheelPicker);
        int resourceId = obtainStyledAttributes.getResourceId(d.g.WheelPicker_wheel_data, 0);
        this.mData = Arrays.asList(getResources().getStringArray(resourceId == 0 ? d.a.WheelArrayDefault : resourceId));
        this.dl = obtainStyledAttributes.getDimensionPixelSize(d.g.WheelPicker_wheel_item_text_size, getResources().getDimensionPixelSize(d.c.WheelItemTextSize));
        this.de = obtainStyledAttributes.getInt(d.g.WheelPicker_wheel_visible_item_count, 7);
        this.dw = obtainStyledAttributes.getInt(d.g.WheelPicker_wheel_selected_item_position, 0);
        this.dI = obtainStyledAttributes.getBoolean(d.g.WheelPicker_wheel_same_width, false);
        this.dF = obtainStyledAttributes.getInt(d.g.WheelPicker_wheel_maximum_width_text_position, -1);
        this.dd = obtainStyledAttributes.getString(d.g.WheelPicker_wheel_maximum_width_text);
        this.dk = obtainStyledAttributes.getColor(d.g.WheelPicker_wheel_selected_item_text_color, -1);
        this.dj = obtainStyledAttributes.getColor(d.g.WheelPicker_wheel_item_text_color, -7829368);
        this.dp = obtainStyledAttributes.getDimensionPixelSize(d.g.WheelPicker_wheel_item_space, getResources().getDimensionPixelSize(d.c.WheelItemSpace));
        this.dM = obtainStyledAttributes.getBoolean(d.g.WheelPicker_wheel_cyclic, false);
        this.dJ = obtainStyledAttributes.getBoolean(d.g.WheelPicker_wheel_indicator, false);
        this.mIndicatorColor = obtainStyledAttributes.getColor(d.g.WheelPicker_wheel_indicator_color, -1166541);
        this.dm = obtainStyledAttributes.getDimensionPixelSize(d.g.WheelPicker_wheel_indicator_size, getResources().getDimensionPixelSize(d.c.WheelIndicatorSize));
        this.dK = obtainStyledAttributes.getBoolean(d.g.WheelPicker_wheel_curtain, false);
        this.f0do = obtainStyledAttributes.getColor(d.g.WheelPicker_wheel_curtain_color, -1996488705);
        this.dL = obtainStyledAttributes.getBoolean(d.g.WheelPicker_wheel_atmospheric, false);
        this.dN = obtainStyledAttributes.getBoolean(d.g.WheelPicker_wheel_curved, false);
        this.dq = obtainStyledAttributes.getInt(d.g.WheelPicker_wheel_item_align, 0);
        obtainStyledAttributes.recycle();
        aK();
        this.mPaint = new Paint(69);
        this.mPaint.setTextSize(this.dl);
        aM();
        aL();
        this.mScroller = new Scroller(getContext());
        if (Build.VERSION.SDK_INT >= 4) {
            ViewConfiguration viewConfiguration = ViewConfiguration.get(getContext());
            this.mMinimumVelocity = viewConfiguration.getScaledMinimumFlingVelocity();
            this.mMaximumVelocity = viewConfiguration.getScaledMaximumFlingVelocity();
            this.mTouchSlop = viewConfiguration.getScaledTouchSlop();
        }
        this.cV = new Rect();
        this.cW = new Rect();
        this.cX = new Rect();
        this.cY = new Rect();
        this.cZ = new Camera();
        this.da = new Matrix();
        this.dc = new Matrix();
    }

    private void aK() {
        if (this.de < 2) {
            throw new ArithmeticException("Wheel's visible item count can not be less than 2!");
        }
        if (this.de % 2 == 0) {
            this.de++;
        }
        this.df = this.de + 2;
        this.dg = this.df / 2;
    }

    private void aL() {
        this.di = 0;
        this.dh = 0;
        if (this.dI) {
            this.dh = (int) this.mPaint.measureText(String.valueOf(this.mData.get(0)));
        } else if (l(this.dF)) {
            this.dh = (int) this.mPaint.measureText(String.valueOf(this.mData.get(this.dF)));
        } else if (!TextUtils.isEmpty(this.dd)) {
            this.dh = (int) this.mPaint.measureText(this.dd);
        } else {
            Iterator it = this.mData.iterator();
            while (it.hasNext()) {
                this.dh = Math.max(this.dh, (int) this.mPaint.measureText(String.valueOf(it.next())));
            }
        }
        Paint.FontMetrics fontMetrics = this.mPaint.getFontMetrics();
        this.di = (int) (fontMetrics.bottom - fontMetrics.top);
    }

    private void aM() {
        switch (this.dq) {
            case 1:
                this.mPaint.setTextAlign(Paint.Align.LEFT);
                break;
            case 2:
                this.mPaint.setTextAlign(Paint.Align.RIGHT);
                break;
            default:
                this.mPaint.setTextAlign(Paint.Align.CENTER);
                break;
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int mode = View.MeasureSpec.getMode(i);
        int mode2 = View.MeasureSpec.getMode(i2);
        int size = View.MeasureSpec.getSize(i);
        int size2 = View.MeasureSpec.getSize(i2);
        int i3 = this.dh;
        int i4 = (this.di * this.de) + (this.dp * (this.de - 1));
        if (this.dN) {
            double d = i4 * 2;
            Double.isNaN(d);
            i4 = (int) (d / 3.141592653589793d);
        }
        if (this.dQ) {
            Log.i(TAG, "Wheel's content size is (" + i3 + ":" + i4 + ")");
        }
        int paddingLeft = i3 + getPaddingLeft() + getPaddingRight();
        int paddingTop = i4 + getPaddingTop() + getPaddingBottom();
        if (this.dQ) {
            Log.i(TAG, "Wheel's size is (" + paddingLeft + ":" + paddingTop + ")");
        }
        setMeasuredDimension(a(mode, size, paddingLeft), a(mode2, size2, paddingTop));
    }

    private int a(int i, int i2, int i3) {
        return i == 1073741824 ? i2 : i == Integer.MIN_VALUE ? Math.min(i3, i2) : i3;
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.cV.set(getPaddingLeft(), getPaddingTop(), getWidth() - getPaddingRight(), getHeight() - getPaddingBottom());
        if (this.dQ) {
            Log.i(TAG, "Wheel's drawn rect size is (" + this.cV.width() + ":" + this.cV.height() + ") and location is (" + this.cV.left + ":" + this.cV.top + ")");
        }
        this.dA = this.cV.centerX();
        this.dB = this.cV.centerY();
        aN();
        this.dv = this.cV.height() / 2;
        this.dt = this.cV.height() / this.de;
        this.du = this.dt / 2;
        aO();
        aP();
        aQ();
    }

    private void aN() {
        switch (this.dq) {
            case 1:
                this.dC = this.cV.left;
                break;
            case 2:
                this.dC = this.cV.right;
                break;
            default:
                this.dC = this.dA;
                break;
        }
        this.dD = (int) (this.dB - ((this.mPaint.ascent() + this.mPaint.descent()) / 2.0f));
    }

    private void aO() {
        int i = this.dw * this.dt;
        this.dy = this.dM ? Integer.MIN_VALUE : ((-this.dt) * (this.mData.size() - 1)) + i;
        if (this.dM) {
            i = Integer.MAX_VALUE;
        }
        this.dz = i;
    }

    private void aP() {
        if (this.dJ) {
            int i = this.dm / 2;
            int i2 = this.dB + this.du;
            int i3 = this.dB - this.du;
            this.cW.set(this.cV.left, i2 - i, this.cV.right, i2 + i);
            this.cX.set(this.cV.left, i3 - i, this.cV.right, i3 + i);
        }
    }

    private void aQ() {
        if (this.dK || this.dk != -1) {
            this.cY.set(this.cV.left, this.dB - this.du, this.cV.right, this.dB + this.du);
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        int i2;
        if (this.cU != null) {
            this.cU.p(this.dE);
        }
        int i3 = ((-this.dE) / this.dt) - this.dg;
        int i4 = this.dw + i3;
        int i5 = -this.dg;
        while (i4 < this.dw + i3 + this.df) {
            String str = "";
            if (this.dM) {
                int size = i4 % this.mData.size();
                if (size < 0) {
                    size += this.mData.size();
                }
                str = String.valueOf(this.mData.get(size));
            } else if (l(i4)) {
                str = String.valueOf(this.mData.get(i4));
            }
            this.mPaint.setColor(this.dj);
            this.mPaint.setStyle(Paint.Style.FILL);
            int i6 = this.dD + (this.dt * i5) + (this.dE % this.dt);
            if (this.dN) {
                float abs = (((this.dD - Math.abs(this.dD - i6)) - this.cV.top) * 1.0f) / (this.dD - this.cV.top);
                if (i6 > this.dD) {
                    i2 = 1;
                } else {
                    i2 = i6 < this.dD ? -1 : 0;
                }
                float f = (-(1.0f - abs)) * 90.0f * i2;
                if (f < -90.0f) {
                    f = -90.0f;
                }
                if (f > 90.0f) {
                    f = 90.0f;
                }
                i = m((int) f);
                int i7 = this.dA;
                switch (this.dq) {
                    case 1:
                        i7 = this.cV.left;
                        break;
                    case 2:
                        i7 = this.cV.right;
                        break;
                }
                int i8 = this.dB - i;
                this.cZ.save();
                this.cZ.rotateX(f);
                this.cZ.getMatrix(this.da);
                this.cZ.restore();
                float f2 = -i7;
                float f3 = -i8;
                this.da.preTranslate(f2, f3);
                float f4 = i7;
                float f5 = i8;
                this.da.postTranslate(f4, f5);
                this.cZ.save();
                this.cZ.translate(0.0f, 0.0f, n(r11));
                this.cZ.getMatrix(this.dc);
                this.cZ.restore();
                this.dc.preTranslate(f2, f3);
                this.dc.postTranslate(f4, f5);
                this.da.postConcat(this.dc);
            } else {
                i = 0;
            }
            if (this.dL) {
                int abs2 = (int) ((((this.dD - Math.abs(this.dD - i6)) * 1.0f) / this.dD) * 255.0f);
                if (abs2 < 0) {
                    abs2 = 0;
                }
                this.mPaint.setAlpha(abs2);
            }
            if (this.dN) {
                i6 = this.dD - i;
            }
            if (this.dk != -1) {
                canvas.save();
                if (this.dN) {
                    canvas.concat(this.da);
                }
                canvas.clipRect(this.cY, Region.Op.DIFFERENCE);
                float f6 = i6;
                canvas.drawText(str, this.dC, f6, this.mPaint);
                canvas.restore();
                this.mPaint.setColor(this.dk);
                canvas.save();
                if (this.dN) {
                    canvas.concat(this.da);
                }
                canvas.clipRect(this.cY);
                canvas.drawText(str, this.dC, f6, this.mPaint);
                canvas.restore();
            } else {
                canvas.save();
                canvas.clipRect(this.cV);
                if (this.dN) {
                    canvas.concat(this.da);
                }
                canvas.drawText(str, this.dC, i6, this.mPaint);
                canvas.restore();
            }
            if (this.dQ) {
                canvas.save();
                canvas.clipRect(this.cV);
                this.mPaint.setColor(-1166541);
                int i9 = this.dB + (this.dt * i5);
                float f7 = i9;
                canvas.drawLine(this.cV.left, f7, this.cV.right, f7, this.mPaint);
                this.mPaint.setColor(-13421586);
                this.mPaint.setStyle(Paint.Style.STROKE);
                canvas.drawRect(this.cV.left, i9 - this.du, this.cV.right, r11 + this.dt, this.mPaint);
                canvas.restore();
            }
            i4++;
            i5++;
        }
        if (this.dK) {
            this.mPaint.setColor(this.f0do);
            this.mPaint.setStyle(Paint.Style.FILL);
            canvas.drawRect(this.cY, this.mPaint);
        }
        if (this.dJ) {
            this.mPaint.setColor(this.mIndicatorColor);
            this.mPaint.setStyle(Paint.Style.FILL);
            canvas.drawRect(this.cW, this.mPaint);
            canvas.drawRect(this.cX, this.mPaint);
        }
        if (this.dQ) {
            this.mPaint.setColor(1144254003);
            this.mPaint.setStyle(Paint.Style.FILL);
            canvas.drawRect(0.0f, 0.0f, getPaddingLeft(), getHeight(), this.mPaint);
            canvas.drawRect(0.0f, 0.0f, getWidth(), getPaddingTop(), this.mPaint);
            canvas.drawRect(getWidth() - getPaddingRight(), 0.0f, getWidth(), getHeight(), this.mPaint);
            canvas.drawRect(0.0f, getHeight() - getPaddingBottom(), getWidth(), getHeight(), this.mPaint);
        }
    }

    private boolean l(int i) {
        return i >= 0 && i < this.mData.size();
    }

    private int m(int i) {
        double sin = Math.sin(Math.toRadians(i));
        double d = this.dv;
        Double.isNaN(d);
        return (int) (sin * d);
    }

    private int n(int i) {
        double d = this.dv;
        double cos = Math.cos(Math.toRadians(i));
        double d2 = this.dv;
        Double.isNaN(d2);
        Double.isNaN(d);
        return (int) (d - (cos * d2));
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code restructure failed: missing block: B:53:0x015d, code lost:
    
        return true;
     */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        switch (motionEvent.getAction()) {
            case 0:
                if (getParent() != null) {
                    getParent().requestDisallowInterceptTouchEvent(true);
                }
                if (this.cS == null) {
                    this.cS = VelocityTracker.obtain();
                } else {
                    this.cS.clear();
                }
                this.cS.addMovement(motionEvent);
                if (!this.mScroller.isFinished()) {
                    this.mScroller.abortAnimation();
                    this.dP = true;
                }
                int y = (int) motionEvent.getY();
                this.dG = y;
                this.dH = y;
                break;
            case 1:
                if (getParent() != null) {
                    getParent().requestDisallowInterceptTouchEvent(false);
                }
                if (!this.dO) {
                    this.cS.addMovement(motionEvent);
                    if (Build.VERSION.SDK_INT >= 4) {
                        this.cS.computeCurrentVelocity(1000, this.mMaximumVelocity);
                    } else {
                        this.cS.computeCurrentVelocity(1000);
                    }
                    this.dP = false;
                    int yVelocity = (int) this.cS.getYVelocity();
                    if (Math.abs(yVelocity) > this.mMinimumVelocity) {
                        this.mScroller.fling(0, this.dE, 0, yVelocity, 0, 0, this.dy, this.dz);
                        this.mScroller.setFinalY(this.mScroller.getFinalY() + o(this.mScroller.getFinalY() % this.dt));
                    } else {
                        this.mScroller.startScroll(0, this.dE, 0, o(this.dE % this.dt));
                    }
                    if (!this.dM) {
                        if (this.mScroller.getFinalY() > this.dz) {
                            this.mScroller.setFinalY(this.dz);
                        } else if (this.mScroller.getFinalY() < this.dy) {
                            this.mScroller.setFinalY(this.dy);
                        }
                    }
                    this.mHandler.post(this);
                    if (this.cS != null) {
                        this.cS.recycle();
                        this.cS = null;
                        break;
                    }
                }
                break;
            case 2:
                if (Math.abs(this.dH - motionEvent.getY()) < this.mTouchSlop) {
                    this.dO = true;
                    break;
                } else {
                    this.dO = false;
                    this.cS.addMovement(motionEvent);
                    if (this.cU != null) {
                        this.cU.r(1);
                    }
                    float y2 = motionEvent.getY() - this.dG;
                    if (Math.abs(y2) >= 1.0f) {
                        this.dE = (int) (this.dE + y2);
                        this.dG = (int) motionEvent.getY();
                        invalidate();
                        break;
                    }
                }
                break;
            case 3:
                if (getParent() != null) {
                    getParent().requestDisallowInterceptTouchEvent(false);
                }
                if (this.cS != null) {
                    this.cS.recycle();
                    this.cS = null;
                    break;
                }
                break;
        }
    }

    private int o(int i) {
        if (Math.abs(i) <= this.du) {
            return -i;
        }
        if (this.dE < 0) {
            return (-this.dt) - i;
        }
        return this.dt - i;
    }

    @Override // java.lang.Runnable
    public void run() {
        if (this.mData == null || this.mData.size() == 0) {
            return;
        }
        if (this.mScroller.isFinished() && !this.dP) {
            if (this.dt == 0) {
                return;
            }
            int size = (((-this.dE) / this.dt) + this.dw) % this.mData.size();
            if (size < 0) {
                size += this.mData.size();
            }
            if (this.dQ) {
                Log.i(TAG, size + ":" + this.mData.get(size) + ":" + this.dE);
            }
            this.dx = size;
            if (this.cT != null) {
                this.cT.onItemSelected(this, this.mData.get(size), size);
            }
            if (this.cU != null) {
                this.cU.q(size);
                this.cU.r(0);
            }
        }
        if (this.mScroller.computeScrollOffset()) {
            if (this.cU != null) {
                this.cU.r(2);
            }
            this.dE = this.mScroller.getCurrY();
            postInvalidate();
            this.mHandler.postDelayed(this, 16L);
        }
    }

    @Override // com.aigestudio.wheelpicker.b
    public void setDebug(boolean z) {
        this.dQ = z;
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getVisibleItemCount() {
        return this.de;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setVisibleItemCount(int i) {
        this.de = i;
        aK();
        requestLayout();
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aE() {
        return this.dM;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setCyclic(boolean z) {
        this.dM = z;
        aO();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setOnItemSelectedListener(a aVar) {
        this.cT = aVar;
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getSelectedItemPosition() {
        return this.dw;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setSelectedItemPosition(int i) {
        int max = Math.max(Math.min(i, this.mData.size() - 1), 0);
        this.dw = max;
        this.dx = max;
        this.dE = 0;
        aO();
        requestLayout();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getCurrentItemPosition() {
        return this.dx;
    }

    @Override // com.aigestudio.wheelpicker.c
    public List getData() {
        return this.mData;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setData(List list) {
        if (list == null) {
            throw new NullPointerException("WheelPicker's data can not be null!");
        }
        this.mData = list;
        if (this.dw > list.size() - 1 || this.dx > list.size() - 1) {
            int size = list.size() - 1;
            this.dx = size;
            this.dw = size;
        } else {
            this.dw = this.dx;
        }
        this.dE = 0;
        aL();
        aO();
        requestLayout();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setSameWidth(boolean z) {
        this.dI = z;
        aL();
        requestLayout();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aF() {
        return this.dI;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setOnWheelChangeListener(b bVar) {
        this.cU = bVar;
    }

    @Override // com.aigestudio.wheelpicker.c
    public String getMaximumWidthText() {
        return this.dd;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setMaximumWidthText(String str) {
        if (str == null) {
            throw new NullPointerException("Maximum width text can not be null!");
        }
        this.dd = str;
        aL();
        requestLayout();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getMaximumWidthTextPosition() {
        return this.dF;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setMaximumWidthTextPosition(int i) {
        if (!l(i)) {
            throw new ArrayIndexOutOfBoundsException("Maximum width text Position must in [0, " + this.mData.size() + "), but current is " + i);
        }
        this.dF = i;
        aL();
        requestLayout();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getSelectedItemTextColor() {
        return this.dk;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setSelectedItemTextColor(int i) {
        this.dk = i;
        aQ();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getItemTextColor() {
        return this.dj;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setItemTextColor(int i) {
        this.dj = i;
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getItemTextSize() {
        return this.dl;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setItemTextSize(int i) {
        this.dl = i;
        this.mPaint.setTextSize(this.dl);
        aL();
        requestLayout();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getItemSpace() {
        return this.dp;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setItemSpace(int i) {
        this.dp = i;
        requestLayout();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setIndicator(boolean z) {
        this.dJ = z;
        aP();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aG() {
        return this.dJ;
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getIndicatorSize() {
        return this.dm;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setIndicatorSize(int i) {
        this.dm = i;
        aP();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getIndicatorColor() {
        return this.mIndicatorColor;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setIndicatorColor(int i) {
        this.mIndicatorColor = i;
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setCurtain(boolean z) {
        this.dK = z;
        aQ();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aH() {
        return this.dK;
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getCurtainColor() {
        return this.f0do;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setCurtainColor(int i) {
        this.f0do = i;
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setAtmospheric(boolean z) {
        this.dL = z;
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aI() {
        return this.dL;
    }

    @Override // com.aigestudio.wheelpicker.c
    public boolean aJ() {
        return this.dN;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setCurved(boolean z) {
        this.dN = z;
        requestLayout();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public int getItemAlign() {
        return this.dq;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setItemAlign(int i) {
        this.dq = i;
        aM();
        aN();
        invalidate();
    }

    @Override // com.aigestudio.wheelpicker.c
    public Typeface getTypeface() {
        if (this.mPaint != null) {
            return this.mPaint.getTypeface();
        }
        return null;
    }

    @Override // com.aigestudio.wheelpicker.c
    public void setTypeface(Typeface typeface) {
        if (this.mPaint != null) {
            this.mPaint.setTypeface(typeface);
        }
        aL();
        requestLayout();
        invalidate();
    }
}
