package com.mimikko.mimikkoui.float_ball;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Point;
import android.os.Build;
import android.support.annotation.ColorInt;
import android.support.annotation.NonNull;
import android.view.WindowManager;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.float_ball.f;
import com.mimikko.mimikkoui.float_ball.menu.FloatMenuView;
import def.axu;
import def.axv;
import def.axw;
import def.bgl;

/* compiled from: FloatingWindowManager.java */
/* loaded from: classes2.dex */
public class d {
    private static final String TAG = "FloatingWindowManager";
    private static final int bVt;
    private WindowManager bVu;
    private int btl = -1;
    private Point cfK = new Point();
    private int cfL;
    private FloatBallView cfx;
    private FloatMenuView cfy;

    static {
        bVt = Build.VERSION.SDK_INT >= 26 ? 2038 : 2002;
    }

    /* compiled from: FloatingWindowManager.java */
    private static class a {
        static final d cfO = new d();

        private a() {
        }
    }

    public static d agP() {
        return a.cfO;
    }

    public WindowManager dA(Context context) {
        if (this.bVu == null) {
            this.bVu = (WindowManager) context.getApplicationContext().getSystemService("window");
        }
        return this.bVu;
    }

    public void dR(@NonNull Context context) {
        if (this.cfx == null) {
            WindowManager dA = dA(context);
            Resources resources = context.getResources();
            this.cfx = new FloatBallView(context);
            WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
            int dimensionPixelOffset = resources.getDimensionPixelOffset(f.g.float_ball_parent_size);
            Point ea = g.ea(context);
            layoutParams.x = ea.x;
            layoutParams.y = ea.y;
            layoutParams.width = dimensionPixelOffset;
            layoutParams.height = dimensionPixelOffset;
            layoutParams.gravity = 8388659;
            layoutParams.type = bVt;
            layoutParams.format = 1;
            layoutParams.flags = 40;
            this.cfx.setLayoutParams(layoutParams);
            this.cfx.setTintColor(dQ(context));
            w(context, g.dZ(context));
            dA.addView(this.cfx, layoutParams);
        }
    }

    public void dS(@NonNull Context context) {
        if (this.cfx != null) {
            try {
                bgl.d(TAG, "toggleAddBallView...");
                this.cfx.setTempReorder(true);
                WindowManager dA = dA(context);
                dA.removeView(this.cfx);
                dA.addView(this.cfx, this.cfx.getWindowParams());
                this.cfx.setTempReorder(false);
            } catch (Exception e) {
                bgl.e(TAG, "toggleAddBallView...", e);
                this.cfx.setTempReorder(false);
            }
        }
    }

    public void dT(@NonNull Context context) {
        if (this.cfy != null || this.cfx == null) {
            return;
        }
        WindowManager dA = dA(context);
        this.cfy = new FloatMenuView(context, true);
        WindowManager.LayoutParams layoutParams = new WindowManager.LayoutParams();
        layoutParams.width = -1;
        layoutParams.height = -1;
        layoutParams.x = 0;
        layoutParams.y = 0;
        layoutParams.gravity = 8388659;
        layoutParams.type = bVt;
        layoutParams.format = 1;
        layoutParams.flags = 262144;
        this.cfy.setTintColor(dQ(context));
        this.cfy.setWindowParams(layoutParams);
        this.cfy.ahh();
        dA.addView(this.cfy, layoutParams);
        agQ();
    }

    /* renamed from: dU, reason: merged with bridge method [inline-methods] */
    public void dX(Context context) {
        if (this.cfy != null) {
            try {
                dA(context).removeView(this.cfy);
            } catch (Exception e) {
                bgl.e(TAG, "removeFloatWindowView", e);
            }
            this.cfy = null;
        }
    }

    public void dV(Context context) {
        if (this.cfx != null) {
            try {
                dA(context).removeView(this.cfx);
            } catch (Exception e) {
                bgl.e(TAG, "removeBallView", e);
            }
            this.cfx = null;
        }
    }

    public void dp(boolean z) {
        if (this.cfx != null) {
            this.cfx.setState(3);
            final int i = z ? 0 : 2;
            Runnable runnable = new Runnable() { // from class: com.mimikko.mimikkoui.float_ball.-$$Lambda$d$2XZmy5Ud_ELnZ7M6x-qOeuypqtQ
                @Override // java.lang.Runnable
                public final void run() {
                    d.this.kN(i);
                }
            };
            if (z) {
                this.cfx.animate().scaleX(1.0f).scaleY(1.0f).alpha(1.0f).setDuration(200L).withEndAction(runnable);
            } else {
                this.cfx.animate().scaleX(0.0f).scaleY(0.0f).alpha(0.0f).setDuration(200L).withEndAction(runnable);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void kN(int i) {
        this.cfx.setState(i);
    }

    private void agQ() {
        if (this.cfx == null || this.cfy == null) {
            return;
        }
        c cVar = new c(this.cfx, this.cfy, true);
        this.cfL = this.cfx.a(this.cfK);
        cVar.q(this.cfK.x, this.cfK.y, this.cfL);
        cVar.getAnimator().start();
    }

    public void i(@NonNull final Context context, boolean z) {
        if (this.cfy == null) {
            return;
        }
        final Runnable runnable = new Runnable() { // from class: com.mimikko.mimikkoui.float_ball.-$$Lambda$d$xk7cOo_H4swMXj2CUfS2hz4MiHM
            @Override // java.lang.Runnable
            public final void run() {
                d.this.dX(context);
            }
        };
        if (z && this.cfx != null) {
            c cVar = new c(this.cfx, this.cfy, false);
            cVar.q(this.cfK.x, this.cfK.y, this.cfL);
            Animator animator = cVar.getAnimator();
            this.cfy.setIsAnim(true);
            animator.addListener(new AnimatorListenerAdapter() { // from class: com.mimikko.mimikkoui.float_ball.d.1
                @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
                public void onAnimationEnd(Animator animator2) {
                    super.onAnimationEnd(animator2);
                    runnable.run();
                }
            });
            animator.start();
            return;
        }
        runnable.run();
    }

    public boolean dW(Context context) {
        return this.cfx != null;
    }

    public FloatBallView agR() {
        return this.cfx;
    }

    public FloatMenuView agS() {
        return this.cfy;
    }

    public void w(@NonNull Context context, int i) {
        if (this.cfx == null) {
            return;
        }
        e floatBallProxy = this.cfx.getFloatBallProxy();
        if (floatBallProxy != null && floatBallProxy.getType() == i) {
            bgl.d(TAG, "updateFloatBallProxy same type FloatBallProxy, type=" + i);
            return;
        }
        e eVar = null;
        switch (i) {
            case 0:
                eVar = new axw(context);
                break;
            case 1:
                eVar = new axu(context);
                break;
            case 2:
                eVar = new axv(context);
                break;
            case 3:
                eVar = new com.mimikko.mimikkoui.float_ball.funs.screen_shoot.a(context);
                break;
        }
        this.cfx.setFloatBallProxy(eVar);
        g.x(context, i);
    }

    public void v(@NonNull Context context, @ColorInt int i) {
        if (i == this.btl) {
            return;
        }
        g.v(context, i);
        this.btl = i;
        if (this.cfx != null) {
            this.cfx.setTintColor(i);
        }
        if (this.cfy != null) {
            this.cfy.setTintColor(i);
        }
    }

    public int dQ(@NonNull Context context) {
        if (this.btl == -1) {
            this.btl = g.dQ(context);
        }
        return this.btl;
    }
}
