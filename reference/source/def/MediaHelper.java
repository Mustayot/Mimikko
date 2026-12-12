/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awu
 * 原始类名 : MediaHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.media.MediaPlayer;
import java.util.Timer;
import java.util.TimerTask;

/* compiled from: MediaHelper.java */
/* loaded from: classes3.dex */
public class MediaHelper {
    private static final float bZn = 1.0f;
    private static final float bZo = 0.0f;
    private static final float bZp = 0.5f;
    private static final int bZq = 1;
    private static final int bZr = 50;
    private MediaPlayer bZl;
    private boolean bZm = false;
    private float bZs;

    /* compiled from: MediaHelper.java */
    public interface R {
        void adD();
    }

    private boolean adG() {
        return this.bZl != null;
    }

    public void s(Context context, int i) {
        this.bZl = MediaPlayer.create(context, i);
    }

    public void setLooping(boolean z) {
        this.bZm = z;
    }

    public void start() {
        if (!adG() || isPlaying()) {
            return;
        }
        this.bZl.setLooping(this.bZm);
        this.bZl.seekTo(0);
        this.bZl.start();
    }

    public void pause() {
        if (adG() && isPlaying()) {
            this.bZl.pause();
        }
    }

    public boolean isPlaying() {
        if (adG()) {
            return this.bZl.isPlaying();
        }
        return false;
    }

    public boolean isLooping() {
        if (adG()) {
            return this.bZl.isLooping();
        }
        return false;
    }

    public void recycle() {
        if (adG()) {
            this.bZl.stop();
            this.bZl.reset();
            this.bZl.release();
            this.bZl = null;
        }
    }

    public void adH() {
        this.bZs = 0.5f;
        aW(0.0f);
        start();
        final Timer timer = new Timer(true);
        timer.schedule(new TimerTask() { // from class: def.awu.1
            @Override // java.util.TimerTask, java.lang.Runnable
            public void run() {
                awu.this.aW(0.1f);
                if (awu.this.bZs == 1.0f) {
                    timer.cancel();
                    timer.purge();
                }
            }
        }, 1L, 1L);
    }

    public void a(final a aVar) {
        if (isPlaying()) {
            this.bZs = 1.0f;
            aW(0.0f);
            final Timer timer = new Timer(true);
            timer.schedule(new TimerTask() { // from class: def.awu.2
                @Override // java.util.TimerTask, java.lang.Runnable
                public void run() {
                    awu.this.aW(-0.1f);
                    if (awu.this.bZs == 0.0f) {
                        awu.this.pause();
                        if (aVar != null) {
                            aVar.adD();
                        }
                        timer.cancel();
                        timer.purge();
                    }
                }
            }, 1L, 50L);
        }
    }

    public void adF() {
        a((a) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aW(float f) {
        if (adG()) {
            this.bZs += f;
            this.bZs = this.bZs >= 0.0f ? this.bZs : 0.0f;
            this.bZs = this.bZs <= 1.0f ? this.bZs : 1.0f;
            this.bZl.setVolume(this.bZs, this.bZs);
        }
    }

    public MediaPlayer adI() {
        return this.bZl;
    }

    public void setOnCompletionListener(MediaPlayer.OnCompletionListener onCompletionListener) {
        if (this.bZl != null) {
            this.bZl.setOnCompletionListener(onCompletionListener);
        }
    }
}
