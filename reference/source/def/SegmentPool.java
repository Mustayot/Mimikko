/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdy
 * 原始类名 : SegmentPool
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/cdy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import javax.annotation.Nullable;

/* compiled from: SegmentPool.java */
/* loaded from: classes.dex */
final class SegmentPool {

    @Nullable
    static cdx dZd = null;
    static long dZf = 0;
    static final long doI = 65536;

    private cdy() {
    }

    static cdx aUJ() {
        synchronized (cdy.class) {
            if (dZd != null) {
                cdx cdxVar = dZd;
                dZd = cdxVar.dZd;
                cdxVar.dZd = null;
                dZf -= PlaybackStateCompat.ACTION_PLAY_FROM_URI;
                return cdxVar;
            }
            return new Segment();
        }
    }

    static void b(cdx cdxVar) {
        if (cdxVar.dZd != null || cdxVar.dZe != null) {
            throw new IllegalArgumentException();
        }
        if (cdxVar.dZb) {
            return;
        }
        synchronized (cdy.class) {
            if (dZf + PlaybackStateCompat.ACTION_PLAY_FROM_URI > 65536) {
                return;
            }
            dZf += PlaybackStateCompat.ACTION_PLAY_FROM_URI;
            cdxVar.dZd = dZd;
            cdxVar.limit = 0;
            cdxVar.pos = 0;
            dZd = cdxVar;
        }
    }
}
