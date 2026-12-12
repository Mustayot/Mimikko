package com.mimikko.live2d.view;

import android.annotation.SuppressLint;
import android.content.Context;
import android.opengl.GLSurfaceView;
import android.os.Handler;
import android.util.Log;
import android.view.GestureDetector;
import android.view.MotionEvent;
import com.mimikko.live2d.framework.f;
import com.mimikko.live2d.framework.m;
import com.mimikko.live2d.framework.n;
import def.aub;
import def.auf;
import def.aul;
import def.bgl;

/* loaded from: classes.dex */
public class Live2dView extends GLSurfaceView {
    public static final String TAG = "Live2dView";
    GestureDetector aPt;
    private a bQB;
    private b bQF;
    private f bQG;
    private n bQH;
    private auf bQI;
    private aul bQJ;
    private m bQK;
    private boolean bQL;
    private float bQM;
    private Runnable bQN;
    private Runnable bQO;
    private final GestureDetector.SimpleOnGestureListener bQP;
    private Handler handler;

    public Live2dView(Context context) {
        super(context);
        this.handler = new Handler();
        this.bQM = 2.0f;
        this.bQN = new Runnable() { // from class: com.mimikko.live2d.view.Live2dView.1
            @Override // java.lang.Runnable
            public void run() {
                if (aub.bOU) {
                    bgl.d(Live2dView.TAG, "start accelHelper");
                }
                Live2dView.this.bQI.stop();
                Live2dView.this.bQI.start();
            }
        };
        this.bQO = new Runnable() { // from class: com.mimikko.live2d.view.Live2dView.2
            @Override // java.lang.Runnable
            public void run() {
                if (aub.bOU) {
                    Log.d(Live2dView.TAG, "stop accelHelper");
                }
                Live2dView.this.bQF.cJ(false);
                Live2dView.this.setVisibility(4);
                Live2dView.this.bQI.stop();
            }
        };
        this.bQP = new GestureDetector.SimpleOnGestureListener() { // from class: com.mimikko.live2d.view.Live2dView.3
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTap(MotionEvent motionEvent) {
                return super.onDoubleTap(motionEvent);
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onDown(MotionEvent motionEvent) {
                super.onDown(motionEvent);
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
                return super.onSingleTapUp(motionEvent) | Live2dView.this.bQB.a(Live2dView.this.getContext(), Live2dView.this.aT(Live2dView.this.bQJ.getX()), Live2dView.this.aU(Live2dView.this.bQJ.getY()));
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onSingleTapUp(MotionEvent motionEvent) {
                return super.onSingleTapUp(motionEvent);
            }
        };
        setFocusable(true);
        setZOrderOnTop(false);
        setEGLConfigChooser(8, 8, 8, 8, 16, 0);
        getHolder().setFormat(-3);
    }

    public void setLive2DManager(a aVar) {
        this.bQB = aVar;
        this.bQF = new b(aVar);
        setRenderer(this.bQF);
        this.aPt = new GestureDetector(getContext(), this.bQP);
        this.bQG = new f();
        this.bQH = new n();
        this.bQH.aR(2.2f);
        this.bQH.setMinScale(0.6f);
        this.bQH.f(-8.0f, 8.0f, -8.0f, 8.0f);
        this.bQJ = new aul();
        this.bQK = new m();
    }

    public void cA(Context context) {
        this.bQI = new auf(context);
    }

    @Override // android.view.View
    @SuppressLint({"ClickableViewAccessibility"})
    public boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z = false;
        if (!this.bQB.bQt) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 6) {
            switch (actionMasked) {
                case 0:
                    int pointerCount = motionEvent.getPointerCount();
                    if (pointerCount == 1) {
                        C(motionEvent.getX(), motionEvent.getY());
                    } else if (pointerCount == 2 && !this.bQB.isLocked()) {
                        i(motionEvent.getX(0), motionEvent.getY(0), motionEvent.getX(1), motionEvent.getY(1));
                    }
                    z = true;
                    break;
                case 1:
                case 3:
                    Zw();
                    break;
                case 2:
                    int pointerCount2 = motionEvent.getPointerCount();
                    if (pointerCount2 == 1) {
                        A(motionEvent.getX(), motionEvent.getY());
                        break;
                    } else if (pointerCount2 == 2 && !this.bQB.isLocked()) {
                        h(motionEvent.getX(0), motionEvent.getY(0), motionEvent.getX(1), motionEvent.getY(1));
                        break;
                    }
                    break;
            }
        } else {
            bgl.d(TAG, "getPointerCount=" + motionEvent.getPointerCount() + ", index=" + motionEvent.getActionIndex());
            if (motionEvent.getPointerCount() == 2) {
                this.bQB.Zq();
            }
        }
        return this.aPt.onTouchEvent(motionEvent) | z;
    }

    @Override // android.opengl.GLSurfaceView, android.view.SurfaceView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        bgl.d(TAG, "onAttachedToWindow");
        if (this.bQL) {
            this.bQL = false;
            if (this.bQB != null) {
                this.bQB.Zg();
            }
        }
    }

    @Override // android.opengl.GLSurfaceView, android.view.SurfaceView, android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.bQL = true;
        bgl.d(TAG, "onDetachedFromWindow");
    }

    @Override // android.opengl.GLSurfaceView
    public void onResume() {
        bgl.d(TAG, "onResume");
        this.bQF.cJ(true);
        setVisibility(0);
        this.handler.removeCallbacks(this.bQN);
        this.handler.removeCallbacks(this.bQO);
        if (this.bQI != null) {
            this.handler.postDelayed(this.bQN, 200L);
        }
    }

    @Override // android.opengl.GLSurfaceView
    public void onPause() {
        bgl.d(TAG, "onPause");
        this.handler.removeCallbacks(this.bQN);
        this.handler.removeCallbacks(this.bQO);
        if (this.bQI != null) {
            this.handler.postDelayed(this.bQO, 200L);
        }
    }

    public void onDestroy() {
        bgl.d(TAG, "onDestroy");
    }

    public void setupView(int i, int i2) {
        float f = i2;
        float f2 = i;
        float f3 = f / f2;
        this.bQH.e(-1.0f, 1.0f, -f3, f3);
        float abs = Math.abs(-2.0f);
        this.bQG.Ye();
        this.bQG.t((-i) / 2.0f, f / 2.0f);
        float f4 = abs / f2;
        this.bQG.u(f4, f4);
    }

    public void update() {
        this.bQK.update();
        this.bQB.s(this.bQK.getX(), this.bQK.getY());
        this.bQI.update();
        if (this.bQI.Yv() > this.bQM) {
            if (aub.bOU) {
                Log.d(TAG, "shake event");
            }
            this.bQB.cz(getContext());
            this.bQI.Yw();
        }
        this.bQB.i(this.bQI.Yx(), this.bQI.Yy(), this.bQI.Yz());
        this.bQF.i(this.bQI.Yx(), this.bQI.Yy(), this.bQI.Yz());
    }

    public void a(float f, float f2, float f3, float f4, float f5, boolean z) {
        boolean Yi = this.bQH.Yi();
        boolean Yj = this.bQH.Yj();
        this.bQH.j(0.0f, 0.0f, f5);
        this.bQH.x(f, f2);
        if (z) {
            if (!Yi && this.bQH.Yi()) {
                this.bQB.Zn();
            }
            if (Yj || !this.bQH.Yj()) {
                return;
            }
            this.bQB.Zo();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float aT(float f) {
        return this.bQH.aF(this.bQG.aD(f));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public float aU(float f) {
        return this.bQH.aG(this.bQG.aE(f));
    }

    public void C(float f, float f2) {
        if (aub.bOV) {
            Log.v(TAG, "touchesBegan x:" + f + " y:" + f2);
        }
        this.bQJ.z(f, f2);
        this.bQK.set(aT(this.bQJ.getX()), aU(this.bQJ.getY()));
    }

    public void i(float f, float f2, float f3, float f4) {
        if (aub.bOV) {
            Log.v(TAG, "touchesBegan x1:" + f + " y1:" + f2 + " x2:" + f3 + " y2:" + f4);
        }
        this.bQJ.g(f, f2, f3, f4);
        this.bQK.set(aT(this.bQJ.getX()), aU(this.bQJ.getY()));
    }

    public void A(float f, float f2) {
        if (aub.bOV) {
            Log.v(TAG, "touchesMovedx:" + f + " y:" + f2);
        }
        this.bQJ.A(f, f2);
        this.bQK.set(aT(this.bQJ.getX()), aU(this.bQJ.getY()));
        if (this.bQJ.Zc() && this.bQJ.Zd() && this.bQJ.Zb() > 100.0f) {
            this.bQB.b(getContext(), aT(this.bQJ.YV()), aU(this.bQJ.YW()));
            this.bQJ.Ze();
        }
    }

    public void h(float f, float f2, float f3, float f4) {
        if (aub.bOV) {
            Log.v(TAG, "touchesMoved x1:" + f + " y1:" + f2 + " x2:" + f3 + " y2:" + f4);
        }
        this.bQB.Zr();
        this.bQJ.h(f, f2, f3, f4);
        float YT = this.bQJ.YT() * this.bQG.getScaleX();
        float YU = this.bQJ.YU() * this.bQG.getScaleY();
        float aD = this.bQG.aD(this.bQJ.getCenterX()) * this.bQJ.getScale();
        float aE = this.bQG.aE(this.bQJ.getCenterY()) * this.bQJ.getScale();
        float scale = this.bQJ.getScale();
        if (aub.bOV) {
            Log.v(TAG, "view  dx:" + YT + " dy:" + YU + " cx:" + aD + " cy:" + aE + " scale:" + scale);
        }
        a(YT, YU, aD, aE, scale, true);
        this.bQK.set(aT(this.bQJ.getX()), aU(this.bQJ.getY()));
    }

    public void Zw() {
        if (aub.bOV) {
            Log.v(TAG, "touchesEnded");
        }
        this.bQB.Zs();
        this.bQK.set(0.0f, 0.0f);
    }

    public n getViewMatrix() {
        return this.bQH;
    }

    public void setShakeValue(float f) {
        this.bQM = f;
    }
}
