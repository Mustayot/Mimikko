/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agj
 * 原始类名 : PictureParameterSet
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Arrays;

/* compiled from: PictureParameterSet.java */
/* loaded from: classes3.dex */
public class PictureParameterSet extends BitstreamElement {
    public int bdT;
    public boolean bmM;
    public int bmN;
    public int bmO;
    public int bmP;
    public int bmQ;
    public boolean bmR;
    public int bmS;
    public int bmT;
    public boolean bmU;
    public int bmV;
    public int bmW;
    public int bmX;
    public int bmY;
    public boolean bmZ;
    public boolean bna;
    public boolean bnb;
    public int[] bnc;
    public int[] bnd;
    public int[] bne;
    public boolean bnf;
    public int[] bng;
    public a bnh;

    /* compiled from: PictureParameterSet.java */
    public static class R {
        public boolean bni;
        public agl bnj = new ScalingMatrix();
        public int bnk;
        public boolean[] bnl;

        public String toString() {
            return "PPSExt{transform_8x8_mode_flag=" + this.bni + ", scalindMatrix=" + this.bnj + ", second_chroma_qp_index_offset=" + this.bnk + ", pic_scaling_list_present_flag=" + this.bnl + '}';
        }
    }

    public static agj N(byte[] bArr) throws IOException {
        return r(new ByteArrayInputStream(bArr));
    }

    public static agj r(InputStream inputStream) throws IOException {
        agp agpVar = new CAVLCReader(inputStream);
        agj agjVar = new PictureParameterSet();
        agjVar.bdT = agpVar.dc("PPS: pic_parameter_set_id");
        agjVar.bmQ = agpVar.dc("PPS: seq_parameter_set_id");
        agjVar.bmM = agpVar.de("PPS: entropy_coding_mode_flag");
        agjVar.bmR = agpVar.de("PPS: pic_order_present_flag");
        agjVar.bmS = agpVar.dc("PPS: num_slice_groups_minus1");
        if (agjVar.bmS > 0) {
            agjVar.bmT = agpVar.dc("PPS: slice_group_map_type");
            int i = 1;
            agjVar.bnc = new int[agjVar.bmS + 1];
            agjVar.bnd = new int[agjVar.bmS + 1];
            agjVar.bne = new int[agjVar.bmS + 1];
            if (agjVar.bmT == 0) {
                for (int i2 = 0; i2 <= agjVar.bmS; i2++) {
                    agjVar.bne[i2] = agpVar.dc("PPS: run_length_minus1");
                }
            } else if (agjVar.bmT == 2) {
                for (int i3 = 0; i3 < agjVar.bmS; i3++) {
                    agjVar.bnc[i3] = agpVar.dc("PPS: top_left");
                    agjVar.bnd[i3] = agpVar.dc("PPS: bottom_right");
                }
            } else if (agjVar.bmT == 3 || agjVar.bmT == 4 || agjVar.bmT == 5) {
                agjVar.bnf = agpVar.de("PPS: slice_group_change_direction_flag");
                agjVar.bmP = agpVar.dc("PPS: slice_group_change_rate_minus1");
            } else if (agjVar.bmT == 6) {
                if (agjVar.bmS + 1 > 4) {
                    i = 3;
                } else if (agjVar.bmS + 1 > 2) {
                    i = 2;
                }
                int dc = agpVar.dc("PPS: pic_size_in_map_units_minus1");
                agjVar.bng = new int[dc + 1];
                for (int i4 = 0; i4 <= dc; i4++) {
                    agjVar.bng[i4] = agpVar.j(i, "PPS: slice_group_id [" + i4 + "]f");
                }
            }
        }
        agjVar.bmN = agpVar.dc("PPS: num_ref_idx_l0_active_minus1");
        agjVar.bmO = agpVar.dc("PPS: num_ref_idx_l1_active_minus1");
        agjVar.bmU = agpVar.de("PPS: weighted_pred_flag");
        agjVar.bmV = (int) agpVar.i(2, "PPS: weighted_bipred_idc");
        agjVar.bmW = agpVar.dd("PPS: pic_init_qp_minus26");
        agjVar.bmX = agpVar.dd("PPS: pic_init_qs_minus26");
        agjVar.bmY = agpVar.dd("PPS: chroma_qp_index_offset");
        agjVar.bmZ = agpVar.de("PPS: deblocking_filter_control_present_flag");
        agjVar.bna = agpVar.de("PPS: constrained_intra_pred_flag");
        agjVar.bnb = agpVar.de("PPS: redundant_pic_cnt_present_flag");
        if (agpVar.Ol()) {
            agjVar.bnh = new R();
            agjVar.bnh.bni = agpVar.de("PPS: transform_8x8_mode_flag");
            if (agpVar.de("PPS: pic_scaling_matrix_present_flag")) {
                for (int i5 = 0; i5 < ((agjVar.bnh.bni ? 1 : 0) * 2) + 6; i5++) {
                    if (agpVar.de("PPS: pic_scaling_list_present_flag")) {
                        agjVar.bnh.bnj.bno = new ScalingList[8];
                        agjVar.bnh.bnj.bnp = new ScalingList[8];
                        if (i5 < 6) {
                            agjVar.bnh.bnj.bno[i5] = agk.a(agpVar, 16);
                        } else {
                            agjVar.bnh.bnj.bnp[i5 - 6] = agk.a(agpVar, 64);
                        }
                    }
                }
            }
            agjVar.bnh.bnk = agpVar.dd("PPS: second_chroma_qp_index_offset");
        }
        agpVar.Ot();
        return agjVar;
    }

    @Override // def.agg
    public void write(OutputStream outputStream) throws IOException {
        agr agrVar = new CAVLCWriter(outputStream);
        agrVar.k(this.bdT, "PPS: pic_parameter_set_id");
        agrVar.k(this.bmQ, "PPS: seq_parameter_set_id");
        agrVar.c(this.bmM, "PPS: entropy_coding_mode_flag");
        agrVar.c(this.bmR, "PPS: pic_order_present_flag");
        agrVar.k(this.bmS, "PPS: num_slice_groups_minus1");
        if (this.bmS > 0) {
            agrVar.k(this.bmT, "PPS: slice_group_map_type");
            int[] iArr = new int[1];
            int[] iArr2 = new int[1];
            int[] iArr3 = new int[1];
            if (this.bmT == 0) {
                for (int i = 0; i <= this.bmS; i++) {
                    agrVar.k(iArr3[i], "PPS: ");
                }
            } else if (this.bmT == 2) {
                for (int i2 = 0; i2 < this.bmS; i2++) {
                    agrVar.k(iArr[i2], "PPS: ");
                    agrVar.k(iArr2[i2], "PPS: ");
                }
            } else {
                int i3 = 3;
                if (this.bmT == 3 || this.bmT == 4 || this.bmT == 5) {
                    agrVar.c(this.bnf, "PPS: slice_group_change_direction_flag");
                    agrVar.k(this.bmP, "PPS: slice_group_change_rate_minus1");
                } else if (this.bmT == 6) {
                    if (this.bmS + 1 <= 4) {
                        i3 = this.bmS + 1 > 2 ? 2 : 1;
                    }
                    agrVar.k(this.bng.length, "PPS: ");
                    for (int i4 = 0; i4 <= this.bng.length; i4++) {
                        agrVar.aT(this.bng[i4], i3);
                    }
                }
            }
        }
        agrVar.k(this.bmN, "PPS: num_ref_idx_l0_active_minus1");
        agrVar.k(this.bmO, "PPS: num_ref_idx_l1_active_minus1");
        agrVar.c(this.bmU, "PPS: weighted_pred_flag");
        agrVar.a(this.bmV, 2, "PPS: weighted_bipred_idc");
        agrVar.l(this.bmW, "PPS: pic_init_qp_minus26");
        agrVar.l(this.bmX, "PPS: pic_init_qs_minus26");
        agrVar.l(this.bmY, "PPS: chroma_qp_index_offset");
        agrVar.c(this.bmZ, "PPS: deblocking_filter_control_present_flag");
        agrVar.c(this.bna, "PPS: constrained_intra_pred_flag");
        agrVar.c(this.bnb, "PPS: redundant_pic_cnt_present_flag");
        if (this.bnh != null) {
            agrVar.c(this.bnh.bni, "PPS: transform_8x8_mode_flag");
            agrVar.c(this.bnh.bnj != null, "PPS: scalindMatrix");
            if (this.bnh.bnj != null) {
                for (int i5 = 0; i5 < ((this.bnh.bni ? 1 : 0) * 2) + 6; i5++) {
                    if (i5 < 6) {
                        agrVar.c(this.bnh.bnj.bno[i5] != null, "PPS: ");
                        if (this.bnh.bnj.bno[i5] != null) {
                            this.bnh.bnj.bno[i5].a(agrVar);
                        }
                    } else {
                        int i6 = i5 - 6;
                        agrVar.c(this.bnh.bnj.bnp[i6] != null, "PPS: ");
                        if (this.bnh.bnj.bnp[i6] != null) {
                            this.bnh.bnj.bnp[i6].a(agrVar);
                        }
                    }
                }
            }
            agrVar.l(this.bnh.bnk, "PPS: ");
        }
        agrVar.Ow();
    }

    public int hashCode() {
        return ((((((((((((((((((((((((((((((((((((((((((((Arrays.hashCode(this.bnd) + 31) * 31) + this.bmY) * 31) + (this.bna ? 1231 : 1237)) * 31) + (this.bmZ ? 1231 : 1237)) * 31) + (this.bmM ? 1231 : 1237)) * 31) + (this.bnh == null ? 0 : this.bnh.hashCode())) * 31) + this.bmN) * 31) + this.bmO) * 31) + this.bmS) * 31) + this.bmW) * 31) + this.bmX) * 31) + (this.bmR ? 1231 : 1237)) * 31) + this.bdT) * 31) + (this.bnb ? 1231 : 1237)) * 31) + Arrays.hashCode(this.bne)) * 31) + this.bmQ) * 31) + (this.bnf ? 1231 : 1237)) * 31) + this.bmP) * 31) + Arrays.hashCode(this.bng)) * 31) + this.bmT) * 31) + Arrays.hashCode(this.bnc)) * 31) + this.bmV) * 31) + (this.bmU ? 1231 : 1237);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        agj agjVar = (agj) obj;
        if (!Arrays.equals(this.bnd, agjVar.bnd) || this.bmY != agjVar.bmY || this.bna != agjVar.bna || this.bmZ != agjVar.bmZ || this.bmM != agjVar.bmM) {
            return false;
        }
        if (this.bnh == null) {
            if (agjVar.bnh != null) {
                return false;
            }
        } else if (!this.bnh.equals(agjVar.bnh)) {
            return false;
        }
        return this.bmN == agjVar.bmN && this.bmO == agjVar.bmO && this.bmS == agjVar.bmS && this.bmW == agjVar.bmW && this.bmX == agjVar.bmX && this.bmR == agjVar.bmR && this.bdT == agjVar.bdT && this.bnb == agjVar.bnb && Arrays.equals(this.bne, agjVar.bne) && this.bmQ == agjVar.bmQ && this.bnf == agjVar.bnf && this.bmP == agjVar.bmP && Arrays.equals(this.bng, agjVar.bng) && this.bmT == agjVar.bmT && Arrays.equals(this.bnc, agjVar.bnc) && this.bmV == agjVar.bmV && this.bmU == agjVar.bmU;
    }

    public String toString() {
        return "PictureParameterSet{\n       entropy_coding_mode_flag=" + this.bmM + ",\n       num_ref_idx_l0_active_minus1=" + this.bmN + ",\n       num_ref_idx_l1_active_minus1=" + this.bmO + ",\n       slice_group_change_rate_minus1=" + this.bmP + ",\n       pic_parameter_set_id=" + this.bdT + ",\n       seq_parameter_set_id=" + this.bmQ + ",\n       pic_order_present_flag=" + this.bmR + ",\n       num_slice_groups_minus1=" + this.bmS + ",\n       slice_group_map_type=" + this.bmT + ",\n       weighted_pred_flag=" + this.bmU + ",\n       weighted_bipred_idc=" + this.bmV + ",\n       pic_init_qp_minus26=" + this.bmW + ",\n       pic_init_qs_minus26=" + this.bmX + ",\n       chroma_qp_index_offset=" + this.bmY + ",\n       deblocking_filter_control_present_flag=" + this.bmZ + ",\n       constrained_intra_pred_flag=" + this.bna + ",\n       redundant_pic_cnt_present_flag=" + this.bnb + ",\n       top_left=" + this.bnc + ",\n       bottom_right=" + this.bnd + ",\n       run_length_minus1=" + this.bne + ",\n       slice_group_change_direction_flag=" + this.bnf + ",\n       slice_group_id=" + this.bng + ",\n       extended=" + this.bnh + '}';
    }
}
