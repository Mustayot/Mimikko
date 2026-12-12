/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abq
 * 原始类名 : MovieCreator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.File;
import java.io.IOException;

/* compiled from: MovieCreator.java */
/* loaded from: classes3.dex */
public class MovieCreator {
    public static abb cE(String str) throws IOException {
        return a(new FileDataSourceImpl(new File(str)));
    }

    public static abb a(aap aapVar) throws IOException {
        sl slVar = new IsoFile(aapVar);
        abb abbVar = new Movie();
        for (ux uxVar : slVar.BP().G(ux.class)) {
            up upVar = (up) ahf.a((aam) uxVar, "mdia[0]/minf[0]/stbl[0]/stsd[0]/enc.[0]/sinf[0]/schm[0]");
            if (upVar != null && (upVar.Dv().equals("cenc") || upVar.Dv().equals("cbc1"))) {
                abbVar.a(new CencMp4TrackImplImpl(String.valueOf(aapVar.toString()) + "[" + uxVar.DI().DK() + "]", uxVar, new IsoFile[0]));
            } else {
                abbVar.a(new Mp4TrackImpl(String.valueOf(aapVar.toString()) + "[" + uxVar.DI().DK() + "]", uxVar, new IsoFile[0]));
            }
        }
        abbVar.a(slVar.BP().CI().CK());
        return abbVar;
    }
}
