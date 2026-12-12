/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agn
 * 原始类名 : VUIParameters
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: VUIParameters.java */
/* loaded from: classes3.dex */
public class VUIParameters {
    public boolean bnZ;
    public int boa;
    public int bob;
    public boolean boc;
    public boolean bod;
    public boolean boe;
    public int bof;
    public boolean bog;
    public boolean boh;
    public int boi;
    public int boj;
    public int bok;
    public boolean bol;
    public int bom;
    public int bon;
    public boolean boo;
    public int bop;
    public int boq;
    public boolean bor;
    public boolean bos;
    public boolean bot;
    public agi bou;
    public agi bov;
    public a bow;
    public agf box;

    /* compiled from: VUIParameters.java */
    public static class R {
        public int boA;
        public int boB;
        public int boC;
        public int boD;
        public int boE;
        public boolean boy;
        public int boz;

        public String toString() {
            return "BitstreamRestriction{motion_vectors_over_pic_boundaries_flag=" + this.boy + ", max_bytes_per_pic_denom=" + this.boz + ", max_bits_per_mb_denom=" + this.boA + ", log2_max_mv_length_horizontal=" + this.boB + ", log2_max_mv_length_vertical=" + this.boC + ", num_reorder_frames=" + this.boD + ", max_dec_frame_buffering=" + this.boE + '}';
        }
    }

    public String toString() {
        return "VUIParameters{\naspect_ratio_info_present_flag=" + this.bnZ + "\n, sar_width=" + this.boa + "\n, sar_height=" + this.bob + "\n, overscan_info_present_flag=" + this.boc + "\n, overscan_appropriate_flag=" + this.bod + "\n, video_signal_type_present_flag=" + this.boe + "\n, video_format=" + this.bof + "\n, video_full_range_flag=" + this.bog + "\n, colour_description_present_flag=" + this.boh + "\n, colour_primaries=" + this.boi + "\n, transfer_characteristics=" + this.boj + "\n, matrix_coefficients=" + this.bok + "\n, chroma_loc_info_present_flag=" + this.bol + "\n, chroma_sample_loc_type_top_field=" + this.bom + "\n, chroma_sample_loc_type_bottom_field=" + this.bon + "\n, timing_info_present_flag=" + this.boo + "\n, num_units_in_tick=" + this.bop + "\n, time_scale=" + this.boq + "\n, fixed_frame_rate_flag=" + this.bor + "\n, low_delay_hrd_flag=" + this.bos + "\n, pic_struct_present_flag=" + this.bot + "\n, nalHRDParams=" + this.bou + "\n, vclHRDParams=" + this.bov + "\n, bitstreamRestriction=" + this.bow + "\n, aspect_ratio=" + this.box + "\n}";
    }
}
