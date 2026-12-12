/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agi
 * 原始类名 : HRDParameters
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Arrays;

/* compiled from: HRDParameters.java */
/* loaded from: classes3.dex */
public class HRDParameters {
    public int bey;
    public int bmD;
    public int bmE;
    public int bmF;
    public int[] bmG;
    public int[] bmH;
    public boolean[] bmI;
    public int bmJ;
    public int bmK;
    public int bmL;

    public String toString() {
        return "HRDParameters{cpb_cnt_minus1=" + this.bmD + ", bit_rate_scale=" + this.bmE + ", cpb_size_scale=" + this.bmF + ", bit_rate_value_minus1=" + Arrays.toString(this.bmG) + ", cpb_size_value_minus1=" + Arrays.toString(this.bmH) + ", cbr_flag=" + Arrays.toString(this.bmI) + ", initial_cpb_removal_delay_length_minus1=" + this.bmJ + ", cpb_removal_delay_length_minus1=" + this.bmK + ", dpb_output_delay_length_minus1=" + this.bmL + ", time_offset_length=" + this.bey + '}';
    }
}
