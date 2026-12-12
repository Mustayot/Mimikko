/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abz
 * 原始类名 : VideoParameterSet
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.lang.reflect.Array;
import java.nio.ByteBuffer;
import java.nio.channels.Channels;

/* compiled from: VideoParameterSet.java */
/* loaded from: classes3.dex */
public class VideoParameterSet {
    ByteBuffer bhc;
    int bhd;

    public abz(ByteBuffer byteBuffer) throws IOException {
        this.bhc = byteBuffer;
        agp agpVar = new CAVLCReader(Channels.newInputStream(new ByteBufferByteChannel((ByteBuffer) byteBuffer.position(0))));
        this.bhd = agpVar.j(4, "vps_parameter_set_id");
        agpVar.j(2, "vps_reserved_three_2bits");
        agpVar.j(6, "vps_max_layers_minus1");
        int j = agpVar.j(3, "vps_max_sub_layers_minus1");
        agpVar.de("vps_temporal_id_nesting_flag");
        agpVar.j(16, "vps_reserved_0xffff_16bits");
        a(j, agpVar);
        boolean de = agpVar.de("vps_sub_layer_ordering_info_present_flag");
        int[] iArr = new int[de ? 1 : j + 1];
        int[] iArr2 = new int[de ? 1 : j + 1];
        int[] iArr3 = new int[de ? 1 : j + 1];
        for (int i = de ? 0 : j; i <= j; i++) {
            iArr[i] = agpVar.dc("vps_max_dec_pic_buffering_minus1[" + i + "]");
            iArr2[i] = agpVar.dc("vps_max_dec_pic_buffering_minus1[" + i + "]");
            iArr3[i] = agpVar.dc("vps_max_dec_pic_buffering_minus1[" + i + "]");
        }
        int j2 = agpVar.j(6, "vps_max_layer_id");
        int dc = agpVar.dc("vps_num_layer_sets_minus1");
        boolean[][] zArr = (boolean[][]) Array.newInstance((Class<?>) boolean.class, dc, j2);
        for (int i2 = 1; i2 <= dc; i2++) {
            for (int i3 = 0; i3 <= j2; i3++) {
                zArr[i2][i3] = agpVar.de("layer_id_included_flag[" + i2 + "][" + i3 + "]");
            }
        }
        if (agpVar.de("vps_timing_info_present_flag")) {
            agpVar.j(32, "vps_num_units_in_tick");
            agpVar.j(32, "vps_time_scale");
            if (agpVar.de("vps_poc_proportional_to_timing_flag")) {
                agpVar.dc("vps_num_ticks_poc_diff_one_minus1");
            }
            int dc2 = agpVar.dc("vps_num_hrd_parameters");
            int[] iArr4 = new int[dc2];
            boolean[] zArr2 = new boolean[dc2];
            for (int i4 = 0; i4 < dc2; i4++) {
                iArr4[i4] = agpVar.dc("hrd_layer_set_idx[" + i4 + "]");
                if (i4 > 0) {
                    zArr2[i4] = agpVar.de("cprms_present_flag[" + i4 + "]");
                } else {
                    zArr2[0] = true;
                }
                a(zArr2[i4], j, agpVar);
            }
        }
        if (agpVar.de("vps_extension_flag")) {
            while (agpVar.Ol()) {
                agpVar.de("vps_extension_data_flag");
            }
        }
        agpVar.Ot();
    }

    public void a(int i, agp agpVar) throws IOException {
        int i2 = i;
        int i3 = 2;
        agpVar.j(2, "general_profile_space ");
        agpVar.de("general_tier_flag");
        agpVar.j(5, "general_profile_idc");
        int i4 = 32;
        boolean[] zArr = new boolean[32];
        int i5 = 0;
        while (i5 < i4) {
            zArr[i5] = agpVar.de("general_profile_compatibility_flag[" + i5 + "]");
            i5++;
            i2 = i;
            i4 = 32;
            i3 = 2;
        }
        agpVar.de("general_progressive_source_flag");
        agpVar.de("general_interlaced_source_flag");
        agpVar.de("general_non_packed_constraint_flag");
        agpVar.de("general_frame_only_constraint_flag");
        agpVar.j(44, "general_reserved_zero_44bits");
        int i6 = 8;
        agpVar.j(8, "general_level_idc");
        boolean[] zArr2 = new boolean[i2];
        boolean[] zArr3 = new boolean[i2];
        int i7 = 0;
        while (i7 < i2) {
            zArr2[i7] = agpVar.de("sub_layer_profile_present_flag[" + i7 + "]");
            zArr3[i7] = agpVar.de("sub_layer_level_present_flag[" + i7 + "]");
            i7++;
            i2 = i;
            i4 = 32;
            i3 = 2;
            i6 = 8;
        }
        if (i2 > 0) {
            for (int i8 = i2; i8 < i6; i8++) {
                agpVar.j(i3, "reserved_zero_2bits");
            }
        }
        int[] iArr = new int[i2];
        boolean[] zArr4 = new boolean[i2];
        int[] iArr2 = new int[i2];
        boolean[][] zArr5 = (boolean[][]) Array.newInstance((Class<?>) boolean.class, i2, i4);
        boolean[] zArr6 = new boolean[i2];
        boolean[] zArr7 = new boolean[i2];
        boolean[] zArr8 = new boolean[i2];
        boolean[] zArr9 = new boolean[i2];
        int[] iArr3 = new int[i2];
        int i9 = 0;
        while (i9 < i2) {
            if (zArr2[i9]) {
                iArr[i9] = agpVar.j(2, "sub_layer_profile_space[" + i9 + "]");
                zArr4[i9] = agpVar.de("sub_layer_tier_flag[" + i9 + "]");
                iArr2[i9] = agpVar.j(5, "sub_layer_profile_idc[" + i9 + "]");
                for (int i10 = 0; i10 < 32; i10++) {
                    zArr5[i9][i10] = agpVar.de("sub_layer_profile_compatibility_flag[" + i9 + "][" + i10 + "]");
                }
                zArr6[i9] = agpVar.de("sub_layer_progressive_source_flag[" + i9 + "]");
                zArr7[i9] = agpVar.de("sub_layer_interlaced_source_flag[" + i9 + "]");
                zArr8[i9] = agpVar.de("sub_layer_non_packed_constraint_flag[" + i9 + "]");
                zArr9[i9] = agpVar.de("sub_layer_frame_only_constraint_flag[" + i9 + "]");
                agpVar.i(44, "reserved");
            }
            if (zArr3[i9]) {
                iArr3[i9] = agpVar.j(8, "sub_layer_level_idc");
            }
            i9++;
            i2 = i;
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:9:0x0064  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void a(boolean z, int i, agp agpVar) throws IOException {
        boolean z2;
        boolean z3;
        boolean z4;
        if (z) {
            z2 = agpVar.de("nal_hrd_parameters_present_flag");
            z3 = agpVar.de("vcl_hrd_parameters_present_flag");
            if (z2 || z3) {
                z4 = agpVar.de("sub_pic_hrd_params_present_flag");
                if (z4) {
                    agpVar.j(8, "tick_divisor_minus2");
                    agpVar.j(5, "du_cpb_removal_delay_increment_length_minus1");
                    agpVar.de("sub_pic_cpb_params_in_pic_timing_sei_flag");
                    agpVar.j(5, "dpb_output_delay_du_length_minus1");
                }
                agpVar.j(4, "bit_rate_scale");
                agpVar.j(4, "cpb_size_scale");
                if (z4) {
                    agpVar.j(4, "cpb_size_du_scale");
                }
                agpVar.j(5, "initial_cpb_removal_delay_length_minus1");
                agpVar.j(5, "au_cpb_removal_delay_length_minus1");
                agpVar.j(5, "dpb_output_delay_length_minus1");
                boolean[] zArr = new boolean[i];
                boolean[] zArr2 = new boolean[i];
                boolean[] zArr3 = new boolean[i];
                int[] iArr = new int[i];
                int[] iArr2 = new int[i];
                for (int i2 = 0; i2 <= i; i2++) {
                    zArr[i2] = agpVar.de("fixed_pic_rate_general_flag[" + i2 + "]");
                    if (!zArr[i2]) {
                        zArr2[i2] = agpVar.de("fixed_pic_rate_within_cvs_flag[" + i2 + "]");
                    }
                    if (zArr2[i2]) {
                        iArr2[i2] = agpVar.dc("elemental_duration_in_tc_minus1[" + i2 + "]");
                    } else {
                        zArr3[i2] = agpVar.de("low_delay_hrd_flag[" + i2 + "]");
                    }
                    if (!zArr3[i2]) {
                        iArr[i2] = agpVar.dc("cpb_cnt_minus1[" + i2 + "]");
                    }
                    if (z2) {
                        a(i2, iArr[i2], z4, agpVar);
                    }
                    if (z3) {
                        a(i2, iArr[i2], z4, agpVar);
                    }
                }
            }
        } else {
            z2 = false;
            z3 = false;
        }
        z4 = false;
        boolean[] zArr4 = new boolean[i];
        boolean[] zArr22 = new boolean[i];
        boolean[] zArr32 = new boolean[i];
        int[] iArr3 = new int[i];
        int[] iArr22 = new int[i];
        while (i2 <= i) {
        }
    }

    void a(int i, int i2, boolean z, agp agpVar) throws IOException {
        int[] iArr = new int[i2];
        int[] iArr2 = new int[i2];
        int[] iArr3 = new int[i2];
        int[] iArr4 = new int[i2];
        boolean[] zArr = new boolean[i2];
        for (int i3 = 0; i3 <= i2; i3++) {
            iArr[i3] = agpVar.dc("bit_rate_value_minus1[" + i3 + "]");
            iArr2[i3] = agpVar.dc("cpb_size_value_minus1[" + i3 + "]");
            if (z) {
                iArr3[i3] = agpVar.dc("cpb_size_du_value_minus1[" + i3 + "]");
                iArr4[i3] = agpVar.dc("bit_rate_du_value_minus1[" + i3 + "]");
            }
            zArr[i3] = agpVar.de("cbr_flag[" + i3 + "]");
        }
    }

    public ByteBuffer KH() {
        return this.bhc;
    }
}
