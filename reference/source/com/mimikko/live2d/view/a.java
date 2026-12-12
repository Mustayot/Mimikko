package com.mimikko.live2d.view;

import android.content.Context;
import android.support.annotation.NonNull;
import android.util.Log;
import com.mimikko.live2d.framework.n;
import com.mimikko.live2d.framework.o;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import def.aub;
import def.auc;
import def.aud;
import def.aue;
import def.auh;
import def.bgl;
import def.bhr;
import javax.microedition.khronos.opengles.GL10;
import jp.live2d.Live2D;

/* compiled from: Live2dManager.java */
/* loaded from: classes.dex */
public abstract class a {
    public static final String TAG = "Live2dManager";
    private String bQx;
    private boolean bQy;
    private ServantOrder bQz;
    protected Context mContext;
    protected boolean bQt = false;
    protected aud bQu = null;
    protected Live2dView bQv = null;
    private boolean bQw = false;
    protected float bMR = 0.0f;
    protected String mTag = TAG;
    private int mViewType = 0;

    /* compiled from: Live2dManager.java */
    /* renamed from: com.mimikko.live2d.view.a$a, reason: collision with other inner class name */
    public interface InterfaceC0037a {
        void Zu();

        void Zv();
    }

    @NonNull
    protected abstract float[] Zk();

    protected boolean Zp() {
        return true;
    }

    public void Zq() {
    }

    public void Zr() {
    }

    public void Zs() {
    }

    protected boolean Zt() {
        return true;
    }

    public abstract void a(InterfaceC0037a interfaceC0037a);

    public boolean isLocked() {
        return false;
    }

    protected boolean isTouchable() {
        return true;
    }

    protected abstract void playSound(ServantOrder servantOrder);

    public a(Context context) {
        this.mContext = context.getApplicationContext();
        Live2D.init();
        o.a(new aue());
    }

    public void jI(int i) {
        this.mViewType = i;
    }

    public int getViewType() {
        return this.mViewType;
    }

    public synchronized Live2dView a(Context context, InterfaceC0037a interfaceC0037a) {
        this.bMR = 0.0f;
        this.bQv = new Live2dView(context);
        this.bQv.setLive2DManager(this);
        this.bQv.cA(context);
        cI(false);
        a(interfaceC0037a);
        return this.bQv;
    }

    protected boolean Zf() {
        return this.bQy;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void cI(boolean z) {
        this.bQy = z;
    }

    public void Zg() {
        this.bQw = true;
    }

    public synchronized void eW(String str) {
        this.bQw = true;
        this.bQx = str;
    }

    public synchronized void Zh() {
        bgl.d(this.mTag, "releaseView...");
        Zi();
        this.bQv.onDestroy();
        this.bQv = null;
    }

    public void b(InterfaceC0037a interfaceC0037a) {
        if (Zf()) {
            onResume();
        } else if (interfaceC0037a != null) {
            a(interfaceC0037a);
        }
    }

    public void onResume() {
        if (aub.bOU) {
            bgl.d(this.mTag, "onResume");
        }
        if (this.bQv != null) {
            this.bQv.onResume();
        }
        if (Zt()) {
            this.bQt = true;
        }
    }

    public void onPause() {
        if (aub.bOU) {
            bgl.d(this.mTag, "onPause");
        }
        if (this.bQv != null) {
            this.bQv.onPause();
        }
        if (Zt()) {
            this.bQt = false;
        }
    }

    private synchronized void Zi() {
        if (this.bQu != null) {
            this.bQu.release();
            this.bQu = null;
        }
    }

    public synchronized boolean Zj() {
        boolean z;
        if (this.bQu == null) {
            z = this.bQv == null;
        }
        return z;
    }

    public synchronized void f(GL10 gl10) {
        if (this.bQv != null) {
            this.bQv.update();
        }
        if (this.bQw) {
            bhr.ix(this.mTag + "#reload");
            this.bQw = false;
            Zi();
            this.bQu = new aud();
            try {
                this.bQu.a(gl10, this.bQx);
            } catch (Exception e) {
                e.printStackTrace();
            }
            this.bQu.Yu();
            float[] Zk = Zk();
            if (this.bQv != null) {
                this.bQv.getViewMatrix().e(Zk);
            }
            bhr.end(this.mTag + "#reload");
        }
        if (this.bQz != null && this.bQu != null && this.bQv != null) {
            a(this.bQz, true);
            this.bQz = null;
        }
    }

    /* JADX INFO: Access modifiers changed from: protected */
    public void a(ServantOrder servantOrder, boolean z) {
        playSound(servantOrder);
        if (this.bQu == null) {
            return;
        }
        if (servantOrder.isSoundExist() && z) {
            this.bQu.eS(servantOrder.getSoundPath());
        }
        if (z && auh.eT(servantOrder.getMotionPath())) {
            this.bQu.c(servantOrder.getMotionPath(), servantOrder.getFadeInMsec(), servantOrder.getFadeOutMsec());
        }
        bgl.d(this.mTag, "playMotion start load idle. duration:" + servantOrder.getDurMsec());
        auc.Yt().d(this.mContext, (long) servantOrder.getDurMsec());
        this.bQu.aC(this.bMR);
    }

    protected int Zl() {
        return this.mViewType == 1 ? 1 : 0;
    }

    public aud Zm() {
        return this.bQu;
    }

    public synchronized void onSurfaceChanged(GL10 gl10, int i, int i2) {
        if (aub.bOU) {
            Log.d(this.mTag, "onSurfaceChanged " + i + " " + i2);
        }
        if (this.bQv != null) {
            this.bQv.setupView(i, i2);
        }
    }

    public boolean a(Context context, float f, float f2) {
        if (aub.bOU) {
            Log.d(this.mTag, "tapEvent view x:" + f + " y:" + f2);
        }
        a(context, 1, f, f2);
        return true;
    }

    public void b(Context context, float f, float f2) {
        if (aub.bOU) {
            Log.d(this.mTag, "flick x:" + f + " y:" + f2);
        }
        a(context, 2, f, f2);
    }

    private synchronized void a(Context context, int i, float f, float f2) {
        if (this.bQu != null && isTouchable()) {
            com.mimikko.live2d.framework.a y = this.bQu.y(f, f2);
            if (y != null && y.getAction() == i) {
                auc.Yt().c(context, y.getActionName(), true);
            }
        }
    }

    public void Zn() {
        if (aub.bOU) {
            bgl.d(this.mTag, "Max scale event.");
        }
    }

    public void Zo() {
        if (aub.bOU) {
            bgl.d(this.mTag, "Min scale event.");
        }
    }

    public void cz(Context context) {
        if (aub.bOU) {
            bgl.d(this.mTag, "Shake event.");
        }
        auc.Yt().c(context, "shake", Zp());
    }

    public synchronized void i(float f, float f2, float f3) {
        if (this.bQu != null) {
            this.bQu.i(f, f2, f3);
        }
    }

    public synchronized void s(float f, float f2) {
        if (this.bQu != null) {
            this.bQu.s(f, f2);
        }
    }

    public n getViewMatrix() {
        if (this.bQv == null) {
            return null;
        }
        return this.bQv.getViewMatrix();
    }

    public void a(ServantOrder servantOrder) {
        this.bQz = servantOrder;
    }
}
