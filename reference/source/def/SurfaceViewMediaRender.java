/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aly
 * 原始类名 : SurfaceViewMediaRender
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aly.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.media.MediaPlayer;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;

/* compiled from: SurfaceViewMediaRender.java */
/* loaded from: classes3.dex */
public class SurfaceViewMediaRender extends MediaRender implements SurfaceHolder.Callback {
    private SurfaceView brp;

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceChanged(SurfaceHolder surfaceHolder, int i, int i2, int i3) {
    }

    public aly(SurfaceView surfaceView) {
        this.brp = surfaceView;
    }

    @Override // def.alw
    public void Qk() {
        this.brp.getHolder().addCallback(this);
        this.brn = !r0.isCreating();
    }

    public SurfaceView Qo() {
        return this.brp;
    }

    @Override // def.alw
    public View Ql() {
        return Qo();
    }

    @Override // def.alw
    public void a(MediaPlayer mediaPlayer) {
        mediaPlayer.setDisplay(this.brp.getHolder());
    }

    @Override // def.alw
    public void b(MediaPlayer mediaPlayer) {
        mediaPlayer.setDisplay(this.brp.getHolder());
    }

    @Override // def.alw
    public boolean Qm() {
        SurfaceHolder holder = this.brp.getHolder();
        return holder == null || holder.isCreating();
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceCreated(SurfaceHolder surfaceHolder) {
        this.brn = true;
        this.bro.PW();
    }

    @Override // android.view.SurfaceHolder.Callback
    public void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        this.brn = false;
        this.bro.PX();
    }
}
