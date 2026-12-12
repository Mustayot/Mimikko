/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.alu
 * 原始类名 : BaseMediaPlayer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/alu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewGroup;
import com.jungle.mediaplayer.base.VideoInfo;
import def.MediaRender;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: BaseMediaPlayer.java */
/* loaded from: classes3.dex */
public abstract class BaseMediaPlayer implements com.jungle.mediaplayer.base.b, alw.a {
    protected static final String TAG = "BaseMediaPlayer";
    protected Handler aK;
    protected alw bqK;
    protected List<com.jungle.mediaplayer.base.c> bqL;
    protected VideoInfo bqM;
    protected int bqN;
    protected int bqO;
    protected boolean bqP;
    protected boolean bqQ;
    protected boolean bqR;
    protected boolean bqS;
    protected int bqT;
    protected int bqU;
    protected int bqV;
    protected boolean bqW;
    protected boolean bqX;
    protected boolean bqY;
    protected Runnable bqZ;
    protected Context mContext;

    /* compiled from: BaseMediaPlayer.java */
    protected interface R {
        void c(com.jungle.mediaplayer.base.c cVar);
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean PN() {
        return false;
    }

    public abstract boolean PR();

    protected abstract void PS();

    protected abstract void PT();

    public alu(Context context) {
        this(context, new MockMediaRender());
    }

    public alu(Context context, alw alwVar) {
        this.bqL = new ArrayList();
        this.aK = new Handler(Looper.getMainLooper());
        this.bqX = true;
        this.bqY = false;
        this.bqZ = new Runnable() { // from class: def.alu.1
            @Override // java.lang.Runnable
            public void run() {
                alu.this.Bj();
            }
        };
        this.mContext = context;
        this.bqK = alwVar;
        alwVar.a(this);
        alwVar.Qk();
    }

    public void b(VideoInfo videoInfo) {
        bgl.d(TAG, "Pre-Play Video.");
        this.bqY = false;
        this.bqP = true;
        this.bqQ = false;
        this.bqS = false;
        this.bqR = false;
        this.bqM = videoInfo;
        this.aK.removeCallbacks(this.bqZ);
        this.aK.postDelayed(this.bqZ, 8000L);
    }

    public void b(com.jungle.mediaplayer.base.c cVar) {
        this.bqL.add(cVar);
    }

    @Override // com.jungle.mediaplayer.base.b
    public void destroy() {
        this.aK.removeCallbacks(this.bqZ);
    }

    public void setAutoResume(boolean z) {
        this.bqX = z;
    }

    public alw PU() {
        return this.bqK;
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean isLoading() {
        return this.bqP;
    }

    @Override // com.jungle.mediaplayer.base.b
    public boolean PM() {
        return this.bqQ;
    }

    public boolean PV() {
        return isLoading() || isPlaying();
    }

    @Override // com.jungle.mediaplayer.base.b
    public int getBufferPercent() {
        return this.bqT;
    }

    public Context getContext() {
        return this.mContext;
    }

    @Override // def.alw.a
    public void PW() {
        if (this.bqW) {
            this.bqW = false;
            PS();
        } else {
            PT();
            if (this.bqX) {
                resume();
            }
        }
    }

    @Override // def.alw.a
    public void PX() {
        pause();
    }

    protected void PY() {
        c(this.bqU, this.bqV, true);
    }

    public static com.jungle.mediaplayer.base.e m(int i, int i2, int i3, int i4) {
        if (i3 == 0 || i4 == 0 || i == 0 || i2 == 0) {
            return null;
        }
        float f = i;
        float f2 = i2;
        float f3 = f / f2;
        float f4 = i3 / i4;
        if (f4 != f3) {
            if (f3 > f4) {
                i = (int) (f2 * f4);
            } else {
                i2 = (int) (f / f4);
            }
        }
        return new com.jungle.mediaplayer.base.e(i, i2);
    }

    public void c(int i, int i2, boolean z) {
        View Ql;
        if (this.bqU == i && this.bqV == i2 && !z) {
            return;
        }
        this.bqU = i;
        this.bqV = i2;
        com.jungle.mediaplayer.base.e m = m(this.bqU, this.bqV, this.bqN, this.bqO);
        if (m == null || (Ql = this.bqK.Ql()) == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = Ql.getLayoutParams();
        layoutParams.width = m.mWidth;
        layoutParams.height = m.mHeight;
        Ql.setLayoutParams(layoutParams);
    }

    protected void a(a aVar) {
        Iterator<com.jungle.mediaplayer.base.c> it = this.bqL.iterator();
        while (it.hasNext()) {
            aVar.c(it.next());
        }
    }

    protected void PZ() {
        bgl.d(TAG, "MediaPlayer Loading...");
        a(new R() { // from class: def.alu.5
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.onLoading();
            }
        });
    }

    protected void Qa() {
        bgl.d(TAG, "MediaPlayer Finish Loading!");
        a(new R() { // from class: def.alu.6
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.PG();
            }
        });
    }

    protected void Bj() {
        this.bqP = false;
        this.bqQ = true;
        bgl.e(TAG, "MediaPlayer Load **Failed**!!");
        a(new R() { // from class: def.alu.7
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.xw();
            }
        });
    }

    protected void m(int i, String str) {
        b(i, true, str);
    }

    protected void b(final int i, final boolean z, final String str) {
        this.bqP = false;
        this.bqQ = true;
        bgl.e(TAG, String.format("MediaPlayer Error. what = %d, message = %s.", Integer.valueOf(i), str));
        a(new R() { // from class: def.alu.8
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.a(i, z, str);
            }
        });
    }

    protected void Qb() {
        bgl.e(TAG, "MediaPlayer Will Play!");
        a(new R() { // from class: def.alu.9
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.PH();
            }
        });
    }

    protected void Qc() {
        bgl.d(TAG, "MediaPlayer Play Current Complete!");
        a(new R() { // from class: def.alu.10
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.PI();
            }
        });
    }

    protected void Qd() {
        bgl.d(TAG, "Video Start Seek!");
        a(new R() { // from class: def.alu.11
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.PJ();
            }
        });
    }

    protected void Qe() {
        bgl.d(TAG, "Video Seek Complete!");
        a(new R() { // from class: def.alu.12
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.PK();
            }
        });
    }

    protected void Qf() {
        bgl.d(TAG, "MediaPlayer Paused.");
        a(new R() { // from class: def.alu.2
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.onPaused();
            }
        });
    }

    protected void Qg() {
        bgl.d(TAG, "MediaPlayer Resumed.");
        a(new R() { // from class: def.alu.3
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.onResumed();
            }
        });
    }

    protected void Qh() {
        bgl.d(TAG, "MediaPlayer Stopped!");
        a(new R() { // from class: def.alu.4
            @Override // def.alu.a
            public void c(com.jungle.mediaplayer.base.c cVar) {
                cVar.onStopped();
            }
        });
    }
}
