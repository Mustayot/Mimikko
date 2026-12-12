package com.jungle.mediaplayer.widgets.control;

import android.content.Context;
import android.media.AudioManager;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.jungle.mediaplayer.base.d;
import com.jungle.mediaplayer.widgets.panel.AdjustPanel;
import com.jungle.mediaplayer.widgets.panel.ProgressAdjustPanel;

/* loaded from: classes.dex */
public class MediaPlayerGestureController {
    private static final int bsa = -1;
    private GestureDetector aSu;
    private View bsb;
    private AdjustPanel bsd;
    private ProgressAdjustPanel bse;
    private FrameLayout bsf;
    private FrameLayout bsg;
    private a bsh;
    private float bsi;
    private Context mContext;
    private AdjustType bsc = AdjustType.None;
    private int mCurrentVolume = 0;
    private boolean bsj = false;
    private float bsk = 0.0f;
    private int bsl = -1;
    private int bsm = 0;
    private Runnable bsn = new Runnable() { // from class: com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.1
        @Override // java.lang.Runnable
        public void run() {
            MediaPlayerGestureController.this.bsh.QR();
        }
    };

    private enum AdjustType {
        None,
        Volume,
        Brightness,
        FastBackwardOrForward
    }

    public interface a {
        void QR();

        void QS();

        void QT();

        boolean QU();

        void f(int i, float f);

        void g(int i, float f);

        int getCurrentPosition();
    }

    public MediaPlayerGestureController(Context context, View view, a aVar) {
        this.bsi = 0.0f;
        this.mContext = context;
        this.bsh = aVar;
        this.bsb = view;
        QX();
        this.bsi = d.bs(context);
    }

    public void y(MotionEvent motionEvent) {
        if (!this.bsh.QU()) {
            reset();
            return;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.bsk = motionEvent.getRawX();
            QY();
        }
        this.aSu.onTouchEvent(motionEvent);
        if (actionMasked == 1 || actionMasked == 3) {
            if (this.bsc == AdjustType.FastBackwardOrForward) {
                this.bsh.g(this.bsm, motionEvent.getRawX() - this.bsk);
                this.bsl = -1;
                this.bsm = 0;
                this.bsk = 0.0f;
            }
            reset();
        }
    }

    private void reset() {
        this.bsc = AdjustType.None;
        this.bse.Rh();
        if (this.bsd != null) {
            this.bsd.Rh();
        }
    }

    public void setAdjustPanelContainer(FrameLayout frameLayout) {
        this.bsf = frameLayout;
        this.bsd = new AdjustPanel(this.mContext);
        this.bsf.removeAllViews();
        this.bsf.addView(this.bsd, new ViewGroup.LayoutParams(-1, -1));
    }

    public void a(FrameLayout frameLayout) {
        this.bsg = frameLayout;
        this.bse = new ProgressAdjustPanel(this.mContext);
        this.bse.setVisibility(8);
        this.bsg.addView(this.bse, new ViewGroup.LayoutParams(-1, -1));
    }

    public void QW() {
        this.bsl = -1;
        this.bsm = 0;
        this.bsk = 0.0f;
    }

    private void QX() {
        this.aSu = new GestureDetector(this.mContext, new GestureDetector.SimpleOnGestureListener() { // from class: com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.2
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onSingleTapUp(MotionEvent motionEvent) {
                MediaPlayerGestureController.this.bsb.postDelayed(MediaPlayerGestureController.this.bsn, 200L);
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTap(MotionEvent motionEvent) {
                MediaPlayerGestureController.this.bsb.removeCallbacks(MediaPlayerGestureController.this.bsn);
                MediaPlayerGestureController.this.bsh.QS();
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
                if (motionEvent == null || motionEvent2 == null) {
                    return true;
                }
                if (MediaPlayerGestureController.this.bsc == AdjustType.None) {
                    if (Math.abs(f) > Math.abs(f2)) {
                        MediaPlayerGestureController.this.bsc = AdjustType.FastBackwardOrForward;
                    } else if (motionEvent.getX() < MediaPlayerGestureController.this.bsb.getMeasuredWidth() / 2) {
                        MediaPlayerGestureController.this.bsc = AdjustType.Brightness;
                    } else {
                        MediaPlayerGestureController.this.bsc = AdjustType.Volume;
                    }
                }
                return MediaPlayerGestureController.this.a(motionEvent, motionEvent2, motionEvent2.getX() - motionEvent.getX(), motionEvent2.getY() - motionEvent.getY());
            }
        });
    }

    private void QY() {
        this.mCurrentVolume = ((AudioManager) this.mContext.getSystemService("audio")).getStreamVolume(3);
        if (this.bsj) {
            this.bsi = d.bt(this.mContext);
        } else {
            this.bsi = d.bs(this.mContext);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(MotionEvent motionEvent, MotionEvent motionEvent2, float f, float f2) {
        if (this.bsc == AdjustType.FastBackwardOrForward) {
            return ar(f);
        }
        if (this.bsc == AdjustType.Brightness) {
            return aq(f2);
        }
        if (this.bsc == AdjustType.Volume) {
            return ap(f2);
        }
        return true;
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x004c  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x004e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private boolean ap(float f) {
        int i;
        int i2;
        if (this.bsd == null) {
            return true;
        }
        float f2 = f * (-1.0f);
        AudioManager audioManager = (AudioManager) this.mContext.getSystemService("audio");
        int streamMaxVolume = audioManager.getStreamMaxVolume(3);
        float f3 = streamMaxVolume;
        float measuredHeight = (f2 / this.bsb.getMeasuredHeight()) * f3 * 1.2f;
        int i3 = (int) measuredHeight;
        if (i3 == 0 && Math.abs(measuredHeight) > 0.2f) {
            if (f2 > 0.0f) {
                i = 1;
            } else if (f2 < 0.0f) {
                i = -1;
            }
            i2 = i + this.mCurrentVolume;
            if (i2 >= 0) {
                i2 = 0;
            } else if (i2 >= streamMaxVolume) {
                i2 = streamMaxVolume;
            }
            audioManager.setStreamVolume(3, i2, 0);
            this.bsd.as(i2 / f3);
            return true;
        }
        i = i3;
        i2 = i + this.mCurrentVolume;
        if (i2 >= 0) {
        }
        audioManager.setStreamVolume(3, i2, 0);
        this.bsd.as(i2 / f3);
        return true;
    }

    private boolean aq(float f) {
        if (this.bsd == null) {
            return true;
        }
        float measuredHeight = this.bsi + (((f * (-1.0f)) / this.bsb.getMeasuredHeight()) * 1.2f);
        float f2 = 1.0f;
        if (measuredHeight < 0.0f) {
            f2 = 0.0f;
        } else if (measuredHeight <= 1.0f) {
            f2 = measuredHeight;
        }
        d.c(this.mContext, f2);
        this.bsd.at(f2);
        this.bsj = true;
        return true;
    }

    private boolean ar(float f) {
        this.bsh.QT();
        if (this.bsl == -1) {
            this.bsl = this.bsh.getCurrentPosition();
        }
        this.bsh.f(this.bsl, f);
        return true;
    }

    public void a(boolean z, int i, int i2) {
        this.bsm = i;
        if (z) {
            this.bse.aY(i, i2);
        } else {
            this.bse.aZ(i, i2);
        }
    }
}
