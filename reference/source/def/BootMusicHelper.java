/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awt
 * 原始类名 : BootMusicHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.media.MediaPlayer;
import def.MediaHelper;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* compiled from: BootMusicHelper.java */
/* loaded from: classes3.dex */
public class BootMusicHelper implements MediaHelper.a {
    private static awt bZh;
    private awu bZj;
    private final String TAG = "BootMusicHelper";
    private int bZi = 1;
    private HashMap<Integer, awu> bZk = new HashMap<>();

    private awt() {
    }

    public static awt adC() {
        if (bZh == null) {
            synchronized (awt.class) {
                if (bZh == null) {
                    bZh = new BootMusicHelper();
                }
            }
        }
        return bZh;
    }

    public void dJ(Context context) {
        for (int i = 1; i <= 6; i++) {
            int identifier = context.getResources().getIdentifier(String.format("mimikko_0%d", Integer.valueOf(i)), "raw", context.getPackageName());
            awu awuVar = new MediaHelper();
            awuVar.s(context, identifier);
            this.bZk.put(Integer.valueOf(i), awuVar);
        }
    }

    public void play(int i) {
        this.bZi = i;
        if (this.bZj != null && this.bZj.isPlaying()) {
            this.bZj.a(this);
        } else {
            this.bZj = this.bZk.get(Integer.valueOf(i));
            this.bZj.adH();
        }
    }

    public void a(MediaPlayer.OnCompletionListener onCompletionListener) {
        awu awuVar = this.bZk.get(6);
        if (awuVar != null) {
            awuVar.setOnCompletionListener(onCompletionListener);
        }
    }

    @Override // def.awu.a
    public void adD() {
        this.bZj = this.bZk.get(Integer.valueOf(this.bZi));
        if (this.bZj != null) {
            this.bZj.adH();
        }
    }

    public void adE() {
        if (this.bZk == null || this.bZk.size() <= 0) {
            return;
        }
        Iterator<Map.Entry<Integer, awu>> it = this.bZk.entrySet().iterator();
        while (it.hasNext()) {
            it.next().getValue().recycle();
        }
    }

    public void adF() {
        if (this.bZj != null) {
            this.bZj.adF();
        }
    }
}
