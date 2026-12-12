/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.alz
 * 原始类名 : TextureViewMediaRender
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/alz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.SurfaceTexture;
import android.media.MediaPlayer;
import android.support.annotation.RequiresApi;
import android.view.Surface;
import android.view.TextureView;
import android.view.View;

/* compiled from: TextureViewMediaRender.java */
@RequiresApi(api = 14)
/* loaded from: classes3.dex */
public class TextureViewMediaRender extends MediaRender implements TextureView.SurfaceTextureListener {
    private TextureView brq;

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    public alz(TextureView textureView) {
        this.brq = textureView;
    }

    @Override // def.alw
    public void Qk() {
        this.brq.setSurfaceTextureListener(this);
        if (this.brq.getSurfaceTexture() != null) {
            this.bro.PW();
        }
    }

    public TextureView Qp() {
        return this.brq;
    }

    @Override // def.alw
    public View Ql() {
        return Qp();
    }

    @Override // def.alw
    public void a(MediaPlayer mediaPlayer) {
        mediaPlayer.setSurface(new Surface(this.brq.getSurfaceTexture()));
    }

    @Override // def.alw
    public void b(MediaPlayer mediaPlayer) {
        mediaPlayer.setSurface(new Surface(this.brq.getSurfaceTexture()));
    }

    @Override // def.alw
    public boolean Qm() {
        return this.brq.getSurfaceTexture() == null;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
        this.brn = true;
        this.bro.PW();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        this.brn = false;
        this.bro.PX();
        return true;
    }
}
