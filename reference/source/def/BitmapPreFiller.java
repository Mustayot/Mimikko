/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nn
 * 原始类名 : BitmapPreFiller
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.os.Handler;
import android.os.Looper;
import android.support.annotation.VisibleForTesting;
import com.bumptech.glide.load.DecodeFormat;
import def.PreFillType;
import java.util.HashMap;

/* compiled from: BitmapPreFiller.java */
/* loaded from: classes.dex */
public final class BitmapPreFiller {
    private final DecodeFormat aCZ;
    private nm aDa;
    private final ml auo;
    private final ng aup;
    private final Handler handler = new Handler(Looper.getMainLooper());

    public nn(ng ngVar, ml mlVar, DecodeFormat decodeFormat) {
        this.aup = ngVar;
        this.auo = mlVar;
        this.aCZ = decodeFormat;
    }

    public void b(np.a... aVarArr) {
        if (this.aDa != null) {
            this.aDa.cancel();
        }
        np[] npVarArr = new PreFillType[aVarArr.length];
        for (int i = 0; i < aVarArr.length; i++) {
            np.a aVar = aVarArr[i];
            if (aVar.getConfig() == null) {
                aVar.e((this.aCZ == DecodeFormat.PREFER_ARGB_8888 || this.aCZ == DecodeFormat.PREFER_ARGB_8888_DISALLOW_HARDWARE) ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565);
            }
            npVarArr[i] = aVar.yL();
        }
        this.aDa = new BitmapPreFillRunner(this.auo, this.aup, a(npVarArr));
        this.handler.post(this.aDa);
    }

    @VisibleForTesting
    no a(np... npVarArr) {
        long maxSize = (this.aup.getMaxSize() - this.aup.yt()) + this.auo.getMaxSize();
        int i = 0;
        for (np npVar : npVarArr) {
            i += npVar.getWeight();
        }
        float f = maxSize / i;
        HashMap hashMap = new HashMap();
        for (np npVar2 : npVarArr) {
            hashMap.put(npVar2, Integer.valueOf(Math.round(npVar2.getWeight() * f) / a(npVar2)));
        }
        return new PreFillQueue(hashMap);
    }

    private static int a(np npVar) {
        return rz.i(npVar.getWidth(), npVar.getHeight(), npVar.getConfig());
    }
}
