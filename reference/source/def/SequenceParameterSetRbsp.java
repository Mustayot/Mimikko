/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aby
 * 原始类名 : SequenceParameterSetRbsp
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aby.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Array;

/* compiled from: SequenceParameterSetRbsp.java */
/* loaded from: classes3.dex */
public class SequenceParameterSetRbsp {
    public aby(InputStream inputStream) throws IOException {
        agp agpVar = new CAVLCReader(inputStream);
        agpVar.i(4, "sps_video_parameter_set_id");
        int i = (int) agpVar.i(3, "sps_max_sub_layers_minus1");
        agpVar.de("sps_temporal_id_nesting_flag");
        a(i, agpVar);
        agpVar.dc("sps_seq_parameter_set_id");
        if (agpVar.dc("chroma_format_idc") == 3) {
            agpVar.Ok();
            agpVar.dc("pic_width_in_luma_samples");
            agpVar.dc("pic_width_in_luma_samples");
            if (agpVar.de("conformance_window_flag")) {
                agpVar.dc("conf_win_left_offset");
                agpVar.dc("conf_win_right_offset");
                agpVar.dc("conf_win_top_offset");
                agpVar.dc("conf_win_bottom_offset");
            }
        }
        agpVar.dc("bit_depth_luma_minus8");
        agpVar.dc("bit_depth_chroma_minus8");
        agpVar.dc("log2_max_pic_order_cnt_lsb_minus4");
        boolean de = agpVar.de("sps_sub_layer_ordering_info_present_flag");
        int i2 = (i - (de ? 0 : i)) + 1;
        int[] iArr = new int[i2];
        int[] iArr2 = new int[i2];
        int[] iArr3 = new int[i2];
        for (int i3 = de ? 0 : i; i3 <= i; i3++) {
            iArr[i3] = agpVar.dc("sps_max_dec_pic_buffering_minus1[" + i3 + "]");
            iArr2[i3] = agpVar.dc("sps_max_num_reorder_pics[" + i3 + "]");
            iArr3[i3] = agpVar.dc("sps_max_latency_increase_plus1[" + i3 + "]");
        }
        agpVar.dc("log2_min_luma_coding_block_size_minus3");
        agpVar.dc("log2_diff_max_min_luma_coding_block_size");
        agpVar.dc("log2_min_transform_block_size_minus2");
        agpVar.dc("log2_diff_max_min_transform_block_size");
        agpVar.dc("max_transform_hierarchy_depth_inter");
        agpVar.dc("max_transform_hierarchy_depth_intra");
        if (agpVar.de("scaling_list_enabled_flag") && agpVar.de("sps_scaling_list_data_present_flag")) {
            a(agpVar);
        }
        agpVar.de("amp_enabled_flag");
        agpVar.de("sample_adaptive_offset_enabled_flag");
        if (agpVar.de("pcm_enabled_flag")) {
            agpVar.i(4, "pcm_sample_bit_depth_luma_minus1");
            agpVar.i(4, "pcm_sample_bit_depth_chroma_minus1");
            agpVar.dc("log2_min_pcm_luma_coding_block_size_minus3");
        }
    }

    private void a(agp agpVar) throws IOException {
        boolean[][] zArr = new boolean[4][];
        int[][] iArr = new int[4][];
        int[][] iArr2 = new int[2][];
        int[][][] iArr3 = new int[4][][];
        int i = 0;
        while (i < 4) {
            int i2 = 0;
            while (true) {
                if (i2 >= (i == 3 ? 2 : 6)) {
                    break;
                }
                zArr[i] = new boolean[i == 3 ? 2 : 6];
                iArr[i] = new int[i == 3 ? 2 : 6];
                iArr3[i] = new int[i == 3 ? 2 : 6][];
                zArr[i][i2] = agpVar.IY();
                if (!zArr[i][i2]) {
                    iArr[i][i2] = agpVar.dc("scaling_list_pred_matrix_id_delta[" + i + "][" + i2 + "]");
                } else {
                    int min = Math.min(64, 1 << ((i << 1) + 4));
                    int i3 = 8;
                    if (i > 1) {
                        int i4 = i - 2;
                        iArr2[i4][i2] = agpVar.dd("scaling_list_dc_coef_minus8[" + i + "- 2][" + i2 + "]");
                        i3 = 8 + iArr2[i4][i2];
                    }
                    iArr3[i][i2] = new int[min];
                    int i5 = i3;
                    for (int i6 = 0; i6 < min; i6++) {
                        i5 = ((i5 + agpVar.dd("scaling_list_delta_coef ")) + 256) % 256;
                        iArr3[i][i2][i6] = i5;
                    }
                }
                i2++;
            }
            i++;
        }
    }

    private void a(int i, agp agpVar) throws IOException {
        int i2 = i;
        int i3 = 2;
        agpVar.j(2, "general_profile_space");
        agpVar.de("general_tier_flag");
        agpVar.j(5, "general_profile_idc");
        int i4 = 32;
        boolean[] zArr = new boolean[32];
        int i5 = 0;
        while (i5 < i4) {
            zArr[i5] = agpVar.IY();
            i5++;
            i2 = i;
            i4 = 32;
            i3 = 2;
        }
        agpVar.de("general_progressive_source_flag");
        agpVar.de("general_interlaced_source_flag");
        agpVar.de("general_non_packed_constraint_flag");
        agpVar.de("general_frame_only_constraint_flag");
        agpVar.i(44, "general_reserved_zero_44bits");
        agpVar.readByte();
        boolean[] zArr2 = new boolean[i2];
        boolean[] zArr3 = new boolean[i2];
        int i6 = 0;
        while (i6 < i2) {
            zArr2[i6] = agpVar.de("sub_layer_profile_present_flag[" + i6 + "]");
            zArr3[i6] = agpVar.de("sub_layer_level_present_flag[" + i6 + "]");
            i6++;
            i2 = i;
            i4 = 32;
            i3 = 2;
        }
        if (i2 > 0) {
            int[] iArr = new int[8];
            for (int i7 = i2; i7 < 8; i7++) {
                iArr[i7] = agpVar.j(i3, "reserved_zero_2bits[" + i7 + "]");
            }
        }
        int[] iArr2 = new int[i2];
        boolean[] zArr4 = new boolean[i2];
        int[] iArr3 = new int[i2];
        boolean[][] zArr5 = (boolean[][]) Array.newInstance((Class<?>) boolean.class, i2, i4);
        boolean[] zArr6 = new boolean[i2];
        boolean[] zArr7 = new boolean[i2];
        boolean[] zArr8 = new boolean[i2];
        boolean[] zArr9 = new boolean[i2];
        long[] jArr = new long[i2];
        int[] iArr4 = new int[i2];
        int i8 = 0;
        while (i8 < i2) {
            if (zArr2[i8]) {
                iArr2[i8] = agpVar.j(2, "sub_layer_profile_space[" + i8 + "]");
                zArr4[i8] = agpVar.de("sub_layer_tier_flag[" + i8 + "]");
                iArr3[i8] = agpVar.j(5, "sub_layer_profile_idc[" + i8 + "]");
                int i9 = 0;
                while (i9 < 32) {
                    zArr5[i8][i9] = agpVar.de("sub_layer_profile_compatibility_flag[" + i8 + "][" + i9 + "]");
                    i9++;
                    zArr7 = zArr7;
                }
                zArr6[i8] = agpVar.de("sub_layer_progressive_source_flag[" + i8 + "]");
                zArr7[i8] = agpVar.de("sub_layer_interlaced_source_flag[" + i8 + "]");
                zArr8[i8] = agpVar.de("sub_layer_non_packed_constraint_flag[" + i8 + "]");
                zArr9[i8] = agpVar.de("sub_layer_frame_only_constraint_flag[" + i8 + "]");
                jArr[i8] = agpVar.hk(44);
            }
            boolean[] zArr10 = zArr7;
            if (zArr3[i8]) {
                iArr4[i8] = agpVar.j(8, "sub_layer_level_idc[" + i8 + "]");
            }
            i8++;
            zArr7 = zArr10;
            i2 = i;
        }
    }
}
