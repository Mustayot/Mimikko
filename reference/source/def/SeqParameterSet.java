/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agm
 * 原始类名 : SeqParameterSet
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.VUIParameters;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;

/* compiled from: SeqParameterSet.java */
/* loaded from: classes3.dex */
public class SeqParameterSet extends BitstreamElement {
    public boolean bdU;
    public int bdX;
    public boolean bmM;
    public int bmQ;
    public boolean bmU;
    public int bmV;
    public boolean bnA;
    public int bnB;
    public long bnC;
    public boolean bnD;
    public boolean bnE;
    public boolean bnF;
    public boolean bnG;
    public boolean bnH;
    public boolean bnI;
    public int bnJ;
    public boolean bnK;
    public int bnL;
    public int bnM;
    public int bnN;
    public boolean bnO;
    public boolean bnP;
    public boolean bnQ;
    public int bnR;
    public int bnS;
    public int bnT;
    public int bnU;
    public int[] bnV;
    public agn bnW;
    public agl bnX;
    public int bnY;
    public boolean bnq;
    public boolean bnr;
    public boolean bns;
    public agh bnt;
    public int bnu;
    public int bnv;
    public int bnw;
    public int bnx;
    public int bny;
    public int bnz;

    public static agm s(InputStream inputStream) throws IOException {
        agp agpVar = new CAVLCReader(inputStream);
        agm agmVar = new SeqParameterSet();
        agmVar.bnB = (int) agpVar.i(8, "SPS: profile_idc");
        agmVar.bnD = agpVar.de("SPS: constraint_set_0_flag");
        agmVar.bnE = agpVar.de("SPS: constraint_set_1_flag");
        agmVar.bnF = agpVar.de("SPS: constraint_set_2_flag");
        agmVar.bnG = agpVar.de("SPS: constraint_set_3_flag");
        agmVar.bnH = agpVar.de("SPS: constraint_set_4_flag");
        agmVar.bnI = agpVar.de("SPS: constraint_set_5_flag");
        agmVar.bnC = agpVar.i(2, "SPS: reserved_zero_2bits");
        agmVar.bnJ = (int) agpVar.i(8, "SPS: level_idc");
        agmVar.bmQ = agpVar.dc("SPS: seq_parameter_set_id");
        if (agmVar.bnB == 100 || agmVar.bnB == 110 || agmVar.bnB == 122 || agmVar.bnB == 144) {
            agmVar.bnt = agh.hj(agpVar.dc("SPS: chroma_format_idc"));
            if (agmVar.bnt == agh.bmA) {
                agmVar.bnK = agpVar.de("SPS: residual_color_transform_flag");
            }
            agmVar.bny = agpVar.dc("SPS: bit_depth_luma_minus8");
            agmVar.bnz = agpVar.dc("SPS: bit_depth_chroma_minus8");
            agmVar.bnA = agpVar.de("SPS: qpprime_y_zero_transform_bypass_flag");
            if (agpVar.de("SPS: seq_scaling_matrix_present_lag")) {
                a(agpVar, agmVar);
            }
        } else {
            agmVar.bnt = agh.bmy;
        }
        agmVar.bnu = agpVar.dc("SPS: log2_max_frame_num_minus4");
        agmVar.bdX = agpVar.dc("SPS: pic_order_cnt_type");
        if (agmVar.bdX == 0) {
            agmVar.bnv = agpVar.dc("SPS: log2_max_pic_order_cnt_lsb_minus4");
        } else if (agmVar.bdX == 1) {
            agmVar.bnq = agpVar.de("SPS: delta_pic_order_always_zero_flag");
            agmVar.bnL = agpVar.dd("SPS: offset_for_non_ref_pic");
            agmVar.bnM = agpVar.dd("SPS: offset_for_top_to_bottom_field");
            agmVar.bnY = agpVar.dc("SPS: num_ref_frames_in_pic_order_cnt_cycle");
            agmVar.bnV = new int[agmVar.bnY];
            for (int i = 0; i < agmVar.bnY; i++) {
                agmVar.bnV[i] = agpVar.dd("SPS: offsetForRefFrame [" + i + "]");
            }
        }
        agmVar.bnN = agpVar.dc("SPS: num_ref_frames");
        agmVar.bnO = agpVar.de("SPS: gaps_in_frame_num_value_allowed_flag");
        agmVar.bnx = agpVar.dc("SPS: pic_width_in_mbs_minus1");
        agmVar.bnw = agpVar.dc("SPS: pic_height_in_map_units_minus1");
        agmVar.bnP = agpVar.de("SPS: frame_mbs_only_flag");
        if (!agmVar.bnP) {
            agmVar.bnr = agpVar.de("SPS: mb_adaptive_frame_field_flag");
        }
        agmVar.bns = agpVar.de("SPS: direct_8x8_inference_flag");
        agmVar.bnQ = agpVar.de("SPS: frame_cropping_flag");
        if (agmVar.bnQ) {
            agmVar.bnR = agpVar.dc("SPS: frame_crop_left_offset");
            agmVar.bnS = agpVar.dc("SPS: frame_crop_right_offset");
            agmVar.bnT = agpVar.dc("SPS: frame_crop_top_offset");
            agmVar.bnU = agpVar.dc("SPS: frame_crop_bottom_offset");
        }
        if (agpVar.de("SPS: vui_parameters_present_flag")) {
            agmVar.bnW = b(agpVar);
        }
        agpVar.Ot();
        return agmVar;
    }

    private static void a(agp agpVar, agm agmVar) throws IOException {
        agmVar.bnX = new ScalingMatrix();
        for (int i = 0; i < 8; i++) {
            if (agpVar.de("SPS: seqScalingListPresentFlag")) {
                agmVar.bnX.bno = new ScalingList[8];
                agmVar.bnX.bnp = new ScalingList[8];
                if (i < 6) {
                    agmVar.bnX.bno[i] = agk.a(agpVar, 16);
                } else {
                    agmVar.bnX.bnp[i - 6] = agk.a(agpVar, 64);
                }
            }
        }
    }

    private static agn b(agp agpVar) throws IOException {
        agn agnVar = new VUIParameters();
        agnVar.bnZ = agpVar.de("VUI: aspect_ratio_info_present_flag");
        if (agnVar.bnZ) {
            agnVar.box = agf.hi((int) agpVar.i(8, "VUI: aspect_ratio"));
            if (agnVar.box == agf.bmw) {
                agnVar.boa = (int) agpVar.i(16, "VUI: sar_width");
                agnVar.bob = (int) agpVar.i(16, "VUI: sar_height");
            }
        }
        agnVar.boc = agpVar.de("VUI: overscan_info_present_flag");
        if (agnVar.boc) {
            agnVar.bod = agpVar.de("VUI: overscan_appropriate_flag");
        }
        agnVar.boe = agpVar.de("VUI: video_signal_type_present_flag");
        if (agnVar.boe) {
            agnVar.bof = (int) agpVar.i(3, "VUI: video_format");
            agnVar.bog = agpVar.de("VUI: video_full_range_flag");
            agnVar.boh = agpVar.de("VUI: colour_description_present_flag");
            if (agnVar.boh) {
                agnVar.boi = (int) agpVar.i(8, "VUI: colour_primaries");
                agnVar.boj = (int) agpVar.i(8, "VUI: transfer_characteristics");
                agnVar.bok = (int) agpVar.i(8, "VUI: matrix_coefficients");
            }
        }
        agnVar.bol = agpVar.de("VUI: chroma_loc_info_present_flag");
        if (agnVar.bol) {
            agnVar.bom = agpVar.dc("VUI chroma_sample_loc_type_top_field");
            agnVar.bon = agpVar.dc("VUI chroma_sample_loc_type_bottom_field");
        }
        agnVar.boo = agpVar.de("VUI: timing_info_present_flag");
        if (agnVar.boo) {
            agnVar.bop = (int) agpVar.i(32, "VUI: num_units_in_tick");
            agnVar.boq = (int) agpVar.i(32, "VUI: time_scale");
            agnVar.bor = agpVar.de("VUI: fixed_frame_rate_flag");
        }
        boolean de = agpVar.de("VUI: nal_hrd_parameters_present_flag");
        if (de) {
            agnVar.bou = c(agpVar);
        }
        boolean de2 = agpVar.de("VUI: vcl_hrd_parameters_present_flag");
        if (de2) {
            agnVar.bov = c(agpVar);
        }
        if (de || de2) {
            agnVar.bos = agpVar.de("VUI: low_delay_hrd_flag");
        }
        agnVar.bot = agpVar.de("VUI: pic_struct_present_flag");
        if (agpVar.de("VUI: bitstream_restriction_flag")) {
            agnVar.bow = new VUIParameters.a();
            agnVar.bow.boy = agpVar.de("VUI: motion_vectors_over_pic_boundaries_flag");
            agnVar.bow.boz = agpVar.dc("VUI max_bytes_per_pic_denom");
            agnVar.bow.boA = agpVar.dc("VUI max_bits_per_mb_denom");
            agnVar.bow.boB = agpVar.dc("VUI log2_max_mv_length_horizontal");
            agnVar.bow.boC = agpVar.dc("VUI log2_max_mv_length_vertical");
            agnVar.bow.boD = agpVar.dc("VUI num_reorder_frames");
            agnVar.bow.boE = agpVar.dc("VUI max_dec_frame_buffering");
        }
        return agnVar;
    }

    private static agi c(agp agpVar) throws IOException {
        agi agiVar = new HRDParameters();
        agiVar.bmD = agpVar.dc("SPS: cpb_cnt_minus1");
        agiVar.bmE = (int) agpVar.i(4, "HRD: bit_rate_scale");
        agiVar.bmF = (int) agpVar.i(4, "HRD: cpb_size_scale");
        agiVar.bmG = new int[agiVar.bmD + 1];
        agiVar.bmH = new int[agiVar.bmD + 1];
        agiVar.bmI = new boolean[agiVar.bmD + 1];
        for (int i = 0; i <= agiVar.bmD; i++) {
            agiVar.bmG[i] = agpVar.dc("HRD: bit_rate_value_minus1");
            agiVar.bmH[i] = agpVar.dc("HRD: cpb_size_value_minus1");
            agiVar.bmI[i] = agpVar.de("HRD: cbr_flag");
        }
        agiVar.bmJ = (int) agpVar.i(5, "HRD: initial_cpb_removal_delay_length_minus1");
        agiVar.bmK = (int) agpVar.i(5, "HRD: cpb_removal_delay_length_minus1");
        agiVar.bmL = (int) agpVar.i(5, "HRD: dpb_output_delay_length_minus1");
        agiVar.bey = (int) agpVar.i(5, "HRD: time_offset_length");
        return agiVar;
    }

    @Override // def.agg
    public void write(OutputStream outputStream) throws IOException {
        agr agrVar = new CAVLCWriter(outputStream);
        agrVar.a(this.bnB, 8, "SPS: profile_idc");
        agrVar.c(this.bnD, "SPS: constraint_set_0_flag");
        agrVar.c(this.bnE, "SPS: constraint_set_1_flag");
        agrVar.c(this.bnF, "SPS: constraint_set_2_flag");
        agrVar.c(this.bnG, "SPS: constraint_set_3_flag");
        agrVar.a(0L, 4, "SPS: reserved");
        agrVar.a(this.bnJ, 8, "SPS: level_idc");
        agrVar.k(this.bmQ, "SPS: seq_parameter_set_id");
        if (this.bnB == 100 || this.bnB == 110 || this.bnB == 122 || this.bnB == 144) {
            agrVar.k(this.bnt.getId(), "SPS: chroma_format_idc");
            if (this.bnt == agh.bmA) {
                agrVar.c(this.bnK, "SPS: residual_color_transform_flag");
            }
            agrVar.k(this.bny, "SPS: ");
            agrVar.k(this.bnz, "SPS: ");
            agrVar.c(this.bnA, "SPS: qpprime_y_zero_transform_bypass_flag");
            agrVar.c(this.bnX != null, "SPS: ");
            if (this.bnX != null) {
                for (int i = 0; i < 8; i++) {
                    if (i < 6) {
                        agrVar.c(this.bnX.bno[i] != null, "SPS: ");
                        if (this.bnX.bno[i] != null) {
                            this.bnX.bno[i].a(agrVar);
                        }
                    } else {
                        int i2 = i - 6;
                        agrVar.c(this.bnX.bnp[i2] != null, "SPS: ");
                        if (this.bnX.bnp[i2] != null) {
                            this.bnX.bnp[i2].a(agrVar);
                        }
                    }
                }
            }
        }
        agrVar.k(this.bnu, "SPS: log2_max_frame_num_minus4");
        agrVar.k(this.bdX, "SPS: pic_order_cnt_type");
        if (this.bdX == 0) {
            agrVar.k(this.bnv, "SPS: log2_max_pic_order_cnt_lsb_minus4");
        } else if (this.bdX == 1) {
            agrVar.c(this.bnq, "SPS: delta_pic_order_always_zero_flag");
            agrVar.l(this.bnL, "SPS: offset_for_non_ref_pic");
            agrVar.l(this.bnM, "SPS: offset_for_top_to_bottom_field");
            agrVar.k(this.bnV.length, "SPS: ");
            for (int i3 = 0; i3 < this.bnV.length; i3++) {
                agrVar.l(this.bnV[i3], "SPS: ");
            }
        }
        agrVar.k(this.bnN, "SPS: num_ref_frames");
        agrVar.c(this.bnO, "SPS: gaps_in_frame_num_value_allowed_flag");
        agrVar.k(this.bnx, "SPS: pic_width_in_mbs_minus1");
        agrVar.k(this.bnw, "SPS: pic_height_in_map_units_minus1");
        agrVar.c(this.bnP, "SPS: frame_mbs_only_flag");
        if (!this.bnP) {
            agrVar.c(this.bnr, "SPS: mb_adaptive_frame_field_flag");
        }
        agrVar.c(this.bns, "SPS: direct_8x8_inference_flag");
        agrVar.c(this.bnQ, "SPS: frame_cropping_flag");
        if (this.bnQ) {
            agrVar.k(this.bnR, "SPS: frame_crop_left_offset");
            agrVar.k(this.bnS, "SPS: frame_crop_right_offset");
            agrVar.k(this.bnT, "SPS: frame_crop_top_offset");
            agrVar.k(this.bnU, "SPS: frame_crop_bottom_offset");
        }
        agrVar.c(this.bnW != null, "SPS: ");
        if (this.bnW != null) {
            a(this.bnW, agrVar);
        }
        agrVar.Ow();
    }

    private void a(agn agnVar, agr agrVar) throws IOException {
        agrVar.c(agnVar.bnZ, "VUI: aspect_ratio_info_present_flag");
        if (agnVar.bnZ) {
            agrVar.a(agnVar.box.getValue(), 8, "VUI: aspect_ratio");
            if (agnVar.box == agf.bmw) {
                agrVar.a(agnVar.boa, 16, "VUI: sar_width");
                agrVar.a(agnVar.bob, 16, "VUI: sar_height");
            }
        }
        agrVar.c(agnVar.boc, "VUI: overscan_info_present_flag");
        if (agnVar.boc) {
            agrVar.c(agnVar.bod, "VUI: overscan_appropriate_flag");
        }
        agrVar.c(agnVar.boe, "VUI: video_signal_type_present_flag");
        if (agnVar.boe) {
            agrVar.a(agnVar.bof, 3, "VUI: video_format");
            agrVar.c(agnVar.bog, "VUI: video_full_range_flag");
            agrVar.c(agnVar.boh, "VUI: colour_description_present_flag");
            if (agnVar.boh) {
                agrVar.a(agnVar.boi, 8, "VUI: colour_primaries");
                agrVar.a(agnVar.boj, 8, "VUI: transfer_characteristics");
                agrVar.a(agnVar.bok, 8, "VUI: matrix_coefficients");
            }
        }
        agrVar.c(agnVar.bol, "VUI: chroma_loc_info_present_flag");
        if (agnVar.bol) {
            agrVar.k(agnVar.bom, "VUI: chroma_sample_loc_type_top_field");
            agrVar.k(agnVar.bon, "VUI: chroma_sample_loc_type_bottom_field");
        }
        agrVar.c(agnVar.boo, "VUI: timing_info_present_flag");
        if (agnVar.boo) {
            agrVar.a(agnVar.bop, 32, "VUI: num_units_in_tick");
            agrVar.a(agnVar.boq, 32, "VUI: time_scale");
            agrVar.c(agnVar.bor, "VUI: fixed_frame_rate_flag");
        }
        agrVar.c(agnVar.bou != null, "VUI: ");
        if (agnVar.bou != null) {
            a(agnVar.bou, agrVar);
        }
        agrVar.c(agnVar.bov != null, "VUI: ");
        if (agnVar.bov != null) {
            a(agnVar.bov, agrVar);
        }
        if (agnVar.bou != null || agnVar.bov != null) {
            agrVar.c(agnVar.bos, "VUI: low_delay_hrd_flag");
        }
        agrVar.c(agnVar.bot, "VUI: pic_struct_present_flag");
        agrVar.c(agnVar.bow != null, "VUI: ");
        if (agnVar.bow != null) {
            agrVar.c(agnVar.bow.boy, "VUI: motion_vectors_over_pic_boundaries_flag");
            agrVar.k(agnVar.bow.boz, "VUI: max_bytes_per_pic_denom");
            agrVar.k(agnVar.bow.boA, "VUI: max_bits_per_mb_denom");
            agrVar.k(agnVar.bow.boB, "VUI: log2_max_mv_length_horizontal");
            agrVar.k(agnVar.bow.boC, "VUI: log2_max_mv_length_vertical");
            agrVar.k(agnVar.bow.boD, "VUI: num_reorder_frames");
            agrVar.k(agnVar.bow.boE, "VUI: max_dec_frame_buffering");
        }
    }

    private void a(agi agiVar, agr agrVar) throws IOException {
        agrVar.k(agiVar.bmD, "HRD: cpb_cnt_minus1");
        agrVar.a(agiVar.bmE, 4, "HRD: bit_rate_scale");
        agrVar.a(agiVar.bmF, 4, "HRD: cpb_size_scale");
        for (int i = 0; i <= agiVar.bmD; i++) {
            agrVar.k(agiVar.bmG[i], "HRD: ");
            agrVar.k(agiVar.bmH[i], "HRD: ");
            agrVar.c(agiVar.bmI[i], "HRD: ");
        }
        agrVar.a(agiVar.bmJ, 5, "HRD: initial_cpb_removal_delay_length_minus1");
        agrVar.a(agiVar.bmK, 5, "HRD: cpb_removal_delay_length_minus1");
        agrVar.a(agiVar.bmL, 5, "HRD: dpb_output_delay_length_minus1");
        agrVar.a(agiVar.bey, 5, "HRD: time_offset_length");
    }

    public String toString() {
        return "SeqParameterSet{ \n        pic_order_cnt_type=" + this.bdX + ", \n        field_pic_flag=" + this.bdU + ", \n        delta_pic_order_always_zero_flag=" + this.bnq + ", \n        weighted_pred_flag=" + this.bmU + ", \n        weighted_bipred_idc=" + this.bmV + ", \n        entropy_coding_mode_flag=" + this.bmM + ", \n        mb_adaptive_frame_field_flag=" + this.bnr + ", \n        direct_8x8_inference_flag=" + this.bns + ", \n        chroma_format_idc=" + this.bnt + ", \n        log2_max_frame_num_minus4=" + this.bnu + ", \n        log2_max_pic_order_cnt_lsb_minus4=" + this.bnv + ", \n        pic_height_in_map_units_minus1=" + this.bnw + ", \n        pic_width_in_mbs_minus1=" + this.bnx + ", \n        bit_depth_luma_minus8=" + this.bny + ", \n        bit_depth_chroma_minus8=" + this.bnz + ", \n        qpprime_y_zero_transform_bypass_flag=" + this.bnA + ", \n        profile_idc=" + this.bnB + ", \n        constraint_set_0_flag=" + this.bnD + ", \n        constraint_set_1_flag=" + this.bnE + ", \n        constraint_set_2_flag=" + this.bnF + ", \n        constraint_set_3_flag=" + this.bnG + ", \n        constraint_set_4_flag=" + this.bnH + ", \n        constraint_set_5_flag=" + this.bnI + ", \n        level_idc=" + this.bnJ + ", \n        seq_parameter_set_id=" + this.bmQ + ", \n        residual_color_transform_flag=" + this.bnK + ", \n        offset_for_non_ref_pic=" + this.bnL + ", \n        offset_for_top_to_bottom_field=" + this.bnM + ", \n        num_ref_frames=" + this.bnN + ", \n        gaps_in_frame_num_value_allowed_flag=" + this.bnO + ", \n        frame_mbs_only_flag=" + this.bnP + ", \n        frame_cropping_flag=" + this.bnQ + ", \n        frame_crop_left_offset=" + this.bnR + ", \n        frame_crop_right_offset=" + this.bnS + ", \n        frame_crop_top_offset=" + this.bnT + ", \n        frame_crop_bottom_offset=" + this.bnU + ", \n        offsetForRefFrame=" + this.bnV + ", \n        vuiParams=" + this.bnW + ", \n        scalingMatrix=" + this.bnX + ", \n        num_ref_frames_in_pic_order_cnt_cycle=" + this.bnY + '}';
    }
}
