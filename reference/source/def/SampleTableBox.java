/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.um
 * 原始类名 : SampleTableBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/um.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: SampleTableBox.java */
/* loaded from: classes.dex */
public class SampleTableBox extends AbstractContainerBox {
    public static final String TYPE = "stbl";
    private un aMh;

    public um() {
        super(TYPE);
    }

    public uk Dk() {
        for (sv svVar : Ch()) {
            if (svVar instanceof SampleDescriptionBox) {
                return (uk) svVar;
            }
        }
        return null;
    }

    public ul Dl() {
        for (sv svVar : Ch()) {
            if (svVar instanceof SampleSizeBox) {
                return (ul) svVar;
            }
        }
        return null;
    }

    public un Dm() {
        if (this.aMh != null) {
            return this.aMh;
        }
        for (sv svVar : Ch()) {
            if (svVar instanceof SampleToChunkBox) {
                this.aMh = (un) svVar;
                return this.aMh;
            }
        }
        return null;
    }

    public sx Dn() {
        for (sv svVar : Ch()) {
            if (svVar instanceof ChunkOffsetBox) {
                return (sx) svVar;
            }
        }
        return null;
    }

    public uv Do() {
        for (sv svVar : Ch()) {
            if (svVar instanceof TimeToSampleBox) {
                return (uv) svVar;
            }
        }
        return null;
    }

    public uu Dp() {
        for (sv svVar : Ch()) {
            if (svVar instanceof SyncSampleBox) {
                return (uu) svVar;
            }
        }
        return null;
    }

    public ta Dq() {
        for (sv svVar : Ch()) {
            if (svVar instanceof CompositionTimeToSample) {
                return (ta) svVar;
            }
        }
        return null;
    }

    public uj Dr() {
        for (sv svVar : Ch()) {
            if (svVar instanceof SampleDependencyTypeBox) {
                return (uj) svVar;
            }
        }
        return null;
    }
}
