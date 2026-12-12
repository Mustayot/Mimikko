package com.jungle.mediaplayer.widgets;

import android.app.Activity;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.media.AudioManager;
import android.support.annotation.Nullable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import com.jungle.mediaplayer.base.b;
import com.jungle.mediaplayer.base.c;
import com.jungle.mediaplayer.base.d;
import com.jungle.mediaplayer.base.e;
import com.jungle.mediaplayer.base.f;
import com.jungle.mediaplayer.c;
import com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController;
import com.jungle.mediaplayer.widgets.control.PlayerBottomControl;
import com.jungle.mediaplayer.widgets.control.PlayerLoadingControl;
import com.jungle.mediaplayer.widgets.control.PlayerTopControl;
import com.jungle.mediaplayer.widgets.panel.LockOrientationPanel;
import com.mimikko.mimikkoui.launcher_info_assistant.ui.usercard.UserCardPresenter;

/* loaded from: classes.dex */
public abstract class MediaPlayerFrame extends FrameLayout implements b, PlayerTopControl.a {
    private static final String TAG = "MediaPlayerFrame";
    public static final boolean brH = false;
    protected FrameLayout brI;
    protected f brJ;
    protected MediaPlayerGestureController brK;
    protected LockOrientationPanel brL;
    protected PlayerTopControl brM;
    protected PlayerBottomControl brN;
    protected PlayerLoadingControl brO;
    protected Point brP;
    protected boolean brQ;
    protected boolean brR;
    protected boolean brS;
    protected boolean brT;

    @Nullable
    protected a brU;
    private Runnable brV;
    private Runnable brW;
    private MediaPlayerGestureController.a brX;
    private f.a brY;

    public interface a {
        boolean QV();
    }

    protected abstract boolean QB();

    protected abstract void aW(int i, int i2);

    public abstract void b(c cVar);

    protected abstract void d(int i, float f);

    protected abstract void e(int i, float f);

    protected abstract void l(boolean z, boolean z2);

    public MediaPlayerFrame(Context context) {
        super(context);
        this.brP = new Point();
        this.brQ = false;
        this.brR = true;
        this.brS = false;
        this.brT = false;
        this.brV = new Runnable() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.3
            @Override // java.lang.Runnable
            public void run() {
                if (MediaPlayerFrame.this.brT) {
                    MediaPlayerFrame.this.QH();
                }
            }
        };
        this.brW = new Runnable() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.4
            @Override // java.lang.Runnable
            public void run() {
                if (MediaPlayerFrame.this.QB()) {
                    return;
                }
                MediaPlayerFrame.this.QN();
            }
        };
        this.brX = new MediaPlayerGestureController.a() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.5
            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QR() {
                if (MediaPlayerFrame.this.brU == null || !MediaPlayerFrame.this.brU.QV()) {
                    MediaPlayerFrame.this.QH();
                }
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QS() {
                if (MediaPlayerFrame.this.isLoading()) {
                    return;
                }
                if (MediaPlayerFrame.this.isPlaying()) {
                    MediaPlayerFrame.this.pause();
                } else {
                    MediaPlayerFrame.this.resume();
                }
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QT() {
                MediaPlayerFrame.this.brN.Rb();
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void f(int i, float f) {
                MediaPlayerFrame.this.d(i, f);
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void g(int i, float f) {
                MediaPlayerFrame.this.e(i, f);
                MediaPlayerFrame.this.brN.Rc();
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public boolean QU() {
                return (MediaPlayerFrame.this.isLoading() || MediaPlayerFrame.this.PM()) ? false : true;
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public int getCurrentPosition() {
                return MediaPlayerFrame.this.getCurrentPosition();
            }
        };
        this.brY = new f.a() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.6
            @Override // com.jungle.mediaplayer.base.f.a
            public void hs(int i) {
                if (MediaPlayerFrame.this.isLoading() || MediaPlayerFrame.this.isPlaying()) {
                    MediaPlayerFrame.this.hw(i);
                }
            }
        };
        init(context);
    }

    public MediaPlayerFrame(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.brP = new Point();
        this.brQ = false;
        this.brR = true;
        this.brS = false;
        this.brT = false;
        this.brV = new Runnable() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.3
            @Override // java.lang.Runnable
            public void run() {
                if (MediaPlayerFrame.this.brT) {
                    MediaPlayerFrame.this.QH();
                }
            }
        };
        this.brW = new Runnable() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.4
            @Override // java.lang.Runnable
            public void run() {
                if (MediaPlayerFrame.this.QB()) {
                    return;
                }
                MediaPlayerFrame.this.QN();
            }
        };
        this.brX = new MediaPlayerGestureController.a() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.5
            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QR() {
                if (MediaPlayerFrame.this.brU == null || !MediaPlayerFrame.this.brU.QV()) {
                    MediaPlayerFrame.this.QH();
                }
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QS() {
                if (MediaPlayerFrame.this.isLoading()) {
                    return;
                }
                if (MediaPlayerFrame.this.isPlaying()) {
                    MediaPlayerFrame.this.pause();
                } else {
                    MediaPlayerFrame.this.resume();
                }
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QT() {
                MediaPlayerFrame.this.brN.Rb();
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void f(int i, float f) {
                MediaPlayerFrame.this.d(i, f);
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void g(int i, float f) {
                MediaPlayerFrame.this.e(i, f);
                MediaPlayerFrame.this.brN.Rc();
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public boolean QU() {
                return (MediaPlayerFrame.this.isLoading() || MediaPlayerFrame.this.PM()) ? false : true;
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public int getCurrentPosition() {
                return MediaPlayerFrame.this.getCurrentPosition();
            }
        };
        this.brY = new f.a() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.6
            @Override // com.jungle.mediaplayer.base.f.a
            public void hs(int i) {
                if (MediaPlayerFrame.this.isLoading() || MediaPlayerFrame.this.isPlaying()) {
                    MediaPlayerFrame.this.hw(i);
                }
            }
        };
        init(context);
    }

    public MediaPlayerFrame(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.brP = new Point();
        this.brQ = false;
        this.brR = true;
        this.brS = false;
        this.brT = false;
        this.brV = new Runnable() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.3
            @Override // java.lang.Runnable
            public void run() {
                if (MediaPlayerFrame.this.brT) {
                    MediaPlayerFrame.this.QH();
                }
            }
        };
        this.brW = new Runnable() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.4
            @Override // java.lang.Runnable
            public void run() {
                if (MediaPlayerFrame.this.QB()) {
                    return;
                }
                MediaPlayerFrame.this.QN();
            }
        };
        this.brX = new MediaPlayerGestureController.a() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.5
            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QR() {
                if (MediaPlayerFrame.this.brU == null || !MediaPlayerFrame.this.brU.QV()) {
                    MediaPlayerFrame.this.QH();
                }
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QS() {
                if (MediaPlayerFrame.this.isLoading()) {
                    return;
                }
                if (MediaPlayerFrame.this.isPlaying()) {
                    MediaPlayerFrame.this.pause();
                } else {
                    MediaPlayerFrame.this.resume();
                }
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void QT() {
                MediaPlayerFrame.this.brN.Rb();
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void f(int i2, float f) {
                MediaPlayerFrame.this.d(i2, f);
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public void g(int i2, float f) {
                MediaPlayerFrame.this.e(i2, f);
                MediaPlayerFrame.this.brN.Rc();
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public boolean QU() {
                return (MediaPlayerFrame.this.isLoading() || MediaPlayerFrame.this.PM()) ? false : true;
            }

            @Override // com.jungle.mediaplayer.widgets.control.MediaPlayerGestureController.a
            public int getCurrentPosition() {
                return MediaPlayerFrame.this.getCurrentPosition();
            }
        };
        this.brY = new f.a() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.6
            @Override // com.jungle.mediaplayer.base.f.a
            public void hs(int i2) {
                if (MediaPlayerFrame.this.isLoading() || MediaPlayerFrame.this.isPlaying()) {
                    MediaPlayerFrame.this.hw(i2);
                }
            }
        };
        init(context);
    }

    private void init(Context context) {
        View.inflate(context, c.i.layout_jungle_media_player_frame, this);
        Qz();
        QF();
        QG();
        QL();
    }

    public FrameLayout getMediaRootLayout() {
        return (FrameLayout) findViewById(c.g.media_root);
    }

    private void Qz() {
        e bu = d.bu(getContext());
        if (getResources().getConfiguration().orientation == 2) {
            this.brP.set(bu.mHeight, bu.mWidth);
        } else {
            this.brP.set(bu.mWidth, bu.mHeight);
        }
        this.brM = (PlayerTopControl) findViewById(c.g.player_top_control);
        this.brN = (PlayerBottomControl) findViewById(c.g.player_bottom_control);
        this.brO = (PlayerLoadingControl) findViewById(c.g.player_loading_control);
        this.brL = (LockOrientationPanel) findViewById(c.g.lock_orientation_panel);
        this.brM.setListener(this);
        this.brN.setOperationHelper(new PlayerBottomControl.a() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.1
            @Override // com.jungle.mediaplayer.widgets.control.PlayerBottomControl.a
            public void QP() {
                if (MediaPlayerFrame.this.isPlaying()) {
                    MediaPlayerFrame.this.pause();
                } else {
                    MediaPlayerFrame.this.resume();
                }
            }

            @Override // com.jungle.mediaplayer.widgets.control.PlayerBottomControl.a
            public void QQ() {
                MediaPlayerFrame.this.ca(!MediaPlayerFrame.this.brQ);
            }
        });
    }

    private void QF() {
        this.brI = (FrameLayout) findViewById(c.g.video_container);
        this.brK = new MediaPlayerGestureController(getContext(), this.brI, this.brX);
        this.brK.a(this.brI);
    }

    private void QG() {
        this.brJ = new f(getContext(), 3);
        this.brJ.a(this.brY);
        if (this.brJ.canDetectOrientation()) {
            this.brJ.enable();
        }
        this.brL.setLockChangedListener(new LockOrientationPanel.a() { // from class: com.jungle.mediaplayer.widgets.MediaPlayerFrame.2
            @Override // com.jungle.mediaplayer.widgets.panel.LockOrientationPanel.a
            public void cb(boolean z) {
                if (z) {
                    return;
                }
                MediaPlayerFrame.this.hw(MediaPlayerFrame.this.brJ.PO());
            }
        });
    }

    public void setAdjustPanelContainer(FrameLayout frameLayout) {
        this.brK.setAdjustPanelContainer(frameLayout);
    }

    public void setFrameHandler(@Nullable a aVar) {
        this.brU = aVar;
    }

    public Bitmap QD() {
        return d.aB(getMediaRootLayout());
    }

    public void destroy() {
        Log.e(TAG, "MediaPlayer Will **Destroy**!!");
        QO();
        QM();
        this.brM.Ra();
        this.brN.Ra();
        this.brJ.disable();
        this.brL.Ra();
        this.brN.Ra();
    }

    protected void QH() {
        if (this.brT) {
            this.brT = false;
            this.brN.setVisibility(8);
            QK();
        } else {
            this.brT = true;
            if (!isLoading()) {
                this.brN.setVisibility(0);
            }
            QJ();
            QL();
        }
    }

    public void dl(String str) {
        this.brO.dl(str);
    }

    public void bY(boolean z) {
        this.brO.bY(z);
    }

    public void bZ(boolean z) {
        this.brO.bZ(z);
        this.brO.setVisibility(0);
    }

    public void QI() {
        this.brO.setVisibility(8);
    }

    public PlayerTopControl getTitleBar() {
        return this.brM;
    }

    public PlayerBottomControl getBottomBar() {
        return this.brN;
    }

    public void setEnableAutoRotation(boolean z) {
        this.brJ.setEnableAutoRotation(z);
    }

    protected void QJ() {
        if (this.brQ || this.brR) {
            this.brM.show();
        }
    }

    protected void QK() {
        this.brM.hide();
    }

    public void setShowTitleBar(boolean z) {
        this.brR = z;
        if (this.brR) {
            QJ();
        } else {
            QK();
        }
    }

    public boolean isFullscreen() {
        return this.brQ;
    }

    protected void QL() {
        QM();
        postDelayed(this.brV, 3000L);
    }

    protected void QM() {
        removeCallbacks(this.brV);
    }

    protected void QN() {
        postDelayed(this.brW, UserCardPresenter.cxy);
    }

    protected void QO() {
        removeCallbacks(this.brW);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        this.brK.y(motionEvent);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void hw(int i) {
        if (((Activity) getContext()).getRequestedOrientation() == i) {
            return;
        }
        if (i == 0) {
            ca(true);
        } else if (i == 8) {
            n(true, true);
        } else if (i == 1) {
            ca(false);
        }
    }

    public void ca(boolean z) {
        n(z, false);
    }

    public void n(boolean z, boolean z2) {
        this.brQ = z;
        if (!this.brQ) {
            QK();
        }
        this.brS = false;
        if (this.brQ) {
            if (this.brN.getVisibility() == 0) {
                QJ();
            } else {
                QK();
            }
            aW(this.brP.y, this.brP.x);
            this.brS = true;
        }
        o(this.brQ, z2);
        l(this.brQ, z2);
        this.brN.cd(this.brQ);
        requestLayout();
    }

    private void o(boolean z, boolean z2) {
        Activity activity = (Activity) getContext();
        if (z) {
            activity.getWindow().addFlags(1024);
            if (z2) {
                activity.setRequestedOrientation(8);
                return;
            } else {
                activity.setRequestedOrientation(0);
                return;
            }
        }
        activity.getWindow().clearFlags(1024);
        if (z2) {
            activity.setRequestedOrientation(9);
        } else {
            activity.setRequestedOrientation(1);
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    protected void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        if (this.brS) {
            return;
        }
        aW(getMeasuredWidth(), getMeasuredHeight());
    }

    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i != 66 && i != 85) {
            switch (i) {
                case 21:
                    seekTo(getCurrentPosition() - 10000);
                    return true;
                case 22:
                    seekTo(getCurrentPosition() + 10000);
                    return true;
                case 23:
                    break;
                case 24:
                    ((AudioManager) getContext().getSystemService("audio")).adjustStreamVolume(3, 1, 5);
                    return true;
                case 25:
                    ((AudioManager) getContext().getSystemService("audio")).adjustStreamVolume(3, -1, 5);
                    return true;
                default:
                    return super.onKeyDown(i, keyEvent);
            }
        }
        if (isPlaying()) {
            pause();
        } else {
            resume();
        }
        return true;
    }
}
