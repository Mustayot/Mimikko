package com.googlecode.mp4parser.authoring.tracks;

import def.aap;
import def.aar;
import def.abd;
import def.abe;
import def.agp;
import def.agu;
import def.bmv;
import def.sm;
import java.io.EOFException;
import java.io.IOException;
import java.lang.reflect.Array;
import java.nio.ByteBuffer;
import java.nio.channels.Channels;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;

/* loaded from: classes.dex */
public class H265TrackImplOld {
    public static final int beF = 32;
    public static final int beG = 33;
    public static final int beH = 34;
    public static final int beI = 35;
    public static final int beJ = 39;
    public static final int beK = 41;
    public static final int beL = 42;
    public static final int beM = 43;
    public static final int beN = 44;
    public static final int beO = 48;
    public static final int beP = 49;
    public static final int beQ = 50;
    public static final int beR = 51;
    public static final int beS = 52;
    public static final int beT = 53;
    public static final int beU = 54;
    public static final int beV = 55;
    private static final int beW = 0;
    private static final int beX = 1;
    private static final int beY = 2;
    private static final int beZ = 3;
    private static final int bfa = 4;
    private static final int bfb = 5;
    private static final int bfc = 6;
    private static final int bfd = 7;
    private static final int bfe = 8;
    private static final int bff = 9;
    private static final int bfg = 16;
    private static final int bfh = 17;
    private static final int bfi = 18;
    private static final int bfj = 19;
    private static final int bfk = 20;
    private static final int bfl = 21;
    private static final long bfm = 1048576;
    LinkedHashMap<Long, ByteBuffer> bfn = new LinkedHashMap<>();
    LinkedHashMap<Long, ByteBuffer> bfo = new LinkedHashMap<>();
    LinkedHashMap<Long, ByteBuffer> bfp = new LinkedHashMap<>();
    List<Long> bfq = new ArrayList();
    List<abd> aNE = new ArrayList();

    public enum PARSE_STATE {
        AUD_SEI_SLICE,
        SEI_SLICE,
        SLICE_OES_EOB;

        /* renamed from: values, reason: to resolve conflict with enum method */
        public static PARSE_STATE[] valuesCustom() {
            PARSE_STATE[] valuesCustom = values();
            int length = valuesCustom.length;
            PARSE_STATE[] parse_stateArr = new PARSE_STATE[length];
            System.arraycopy(valuesCustom, 0, parse_stateArr, 0, length);
            return parse_stateArr;
        }
    }

    public static class b {
        int bft;
        int bfu;
        int bfv;
        int bfw;
    }

    public H265TrackImplOld(aap aapVar) throws IOException {
        a aVar = new a(aapVar);
        ArrayList arrayList = new ArrayList();
        long j = 1;
        long j2 = 1;
        int i = 0;
        while (true) {
            ByteBuffer a2 = a(aVar);
            if (a2 != null) {
                b Q = Q(a2);
                switch (Q.bfu) {
                    case 32:
                        this.bfn.put(Long.valueOf(j2), a2);
                        break;
                    case 33:
                        this.bfo.put(Long.valueOf(j2), a2);
                        break;
                    case 34:
                        this.bfp.put(Long.valueOf(j2), a2);
                        break;
                }
                i = Q.bfu < 32 ? Q.bfu : i;
                if (a(Q.bfu, a2, arrayList) && !arrayList.isEmpty()) {
                    System.err.println("##########################");
                    for (ByteBuffer byteBuffer : arrayList) {
                        b Q2 = Q(byteBuffer);
                        System.err.println(String.format("type: %3d - layer: %3d - tempId: %3d - size: %3d", Integer.valueOf(Q2.bfu), Integer.valueOf(Q2.bfv), Integer.valueOf(Q2.bfw), Integer.valueOf(byteBuffer.limit())));
                        j = 1;
                    }
                    System.err.println("                          ##########################");
                    this.aNE.add(S(arrayList));
                    arrayList.clear();
                    j2 += j;
                }
                arrayList.add(a2);
                if (i >= 16 && i <= 21) {
                    this.bfq.add(Long.valueOf(j2));
                }
                j = 1;
            } else {
                System.err.println("");
                bmv bmvVar = new bmv();
                bmvVar.bL(KB());
                bmvVar.pP(0);
                return;
            }
        }
    }

    public static void main(String[] strArr) throws IOException {
        new H265TrackImplOld(new aar("c:\\content\\test-UHD-HEVC_01_FMV_Med_track1.hvc"));
    }

    private ByteBuffer a(a aVar) throws IOException {
        while (!aVar.Ki()) {
            try {
                aVar.Kk();
            } catch (EOFException unused) {
                return null;
            }
        }
        aVar.Kl();
        while (!aVar.Kj()) {
            aVar.Kk();
        }
        return aVar.Km();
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

    public int P(ByteBuffer byteBuffer) throws IOException {
        agp agpVar = new agp(Channels.newInputStream(new agu((ByteBuffer) byteBuffer.position(0))));
        agpVar.j(4, "vps_parameter_set_id");
        agpVar.j(2, "vps_reserved_three_2bits");
        agpVar.j(6, "vps_max_layers_minus1");
        int j = agpVar.j(3, "vps_max_sub_layers_minus1");
        agpVar.de("vps_temporal_id_nesting_flag");
        agpVar.j(16, "vps_reserved_0xffff_16bits");
        a(j, agpVar);
        boolean de = agpVar.de("vps_sub_layer_ordering_info_present_flag");
        int[] iArr = new int[de ? 0 : j];
        int[] iArr2 = new int[de ? 0 : j];
        int[] iArr3 = new int[de ? 0 : j];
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
        return 0;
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

    private List<bmv.a> KB() {
        bmv.a aVar = new bmv.a();
        aVar.dyV = true;
        aVar.dyX = 32;
        aVar.dyY = new ArrayList();
        for (ByteBuffer byteBuffer : this.bfn.values()) {
            byte[] bArr = new byte[byteBuffer.limit()];
            byteBuffer.position(0);
            byteBuffer.get(bArr);
            aVar.dyY.add(bArr);
        }
        bmv.a aVar2 = new bmv.a();
        aVar2.dyV = true;
        aVar2.dyX = 33;
        aVar2.dyY = new ArrayList();
        for (ByteBuffer byteBuffer2 : this.bfo.values()) {
            byte[] bArr2 = new byte[byteBuffer2.limit()];
            byteBuffer2.position(0);
            byteBuffer2.get(bArr2);
            aVar2.dyY.add(bArr2);
        }
        bmv.a aVar3 = new bmv.a();
        aVar3.dyV = true;
        aVar3.dyX = 33;
        aVar3.dyY = new ArrayList();
        for (ByteBuffer byteBuffer3 : this.bfp.values()) {
            byte[] bArr3 = new byte[byteBuffer3.limit()];
            byteBuffer3.position(0);
            byteBuffer3.get(bArr3);
            aVar3.dyY.add(bArr3);
        }
        return Arrays.asList(aVar, aVar2, aVar3);
    }

    boolean a(int i, ByteBuffer byteBuffer, List<ByteBuffer> list) {
        if (list.isEmpty()) {
            return true;
        }
        boolean z = Q(list.get(list.size() - 1)).bfu <= 31;
        switch (i) {
            case 32:
            case 33:
            case 34:
            case 35:
            case 39:
            case 41:
            case 42:
            case 43:
            case 44:
            case 48:
            case 49:
            case 50:
            case 51:
            case 52:
            case 53:
            case 54:
            case 55:
                if (z) {
                    return true;
                }
                break;
        }
        switch (i) {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
                break;
            default:
                switch (i) {
                }
                return true;
        }
        byteBuffer.position(0);
        byteBuffer.get(new byte[50]);
        byteBuffer.position(2);
        return z && (sm.r(byteBuffer) & 128) > 0;
    }

    public b Q(ByteBuffer byteBuffer) {
        byteBuffer.position(0);
        int p = sm.p(byteBuffer);
        b bVar = new b();
        bVar.bft = (32768 & p) >> 15;
        bVar.bfu = (p & 32256) >> 9;
        bVar.bfv = (p & 504) >> 3;
        bVar.bfw = p & 7;
        return bVar;
    }

    protected abd S(List<ByteBuffer> list) {
        byte[] bArr = new byte[list.size() * 4];
        ByteBuffer wrap = ByteBuffer.wrap(bArr);
        Iterator<ByteBuffer> it = list.iterator();
        while (it.hasNext()) {
            wrap.putInt(it.next().remaining());
        }
        ByteBuffer[] byteBufferArr = new ByteBuffer[list.size() * 2];
        for (int i = 0; i < list.size(); i++) {
            int i2 = i * 2;
            byteBufferArr[i2] = ByteBuffer.wrap(bArr, i * 4, 4);
            byteBufferArr[i2 + 1] = list.get(i);
        }
        return new abe(byteBufferArr);
    }

    class a {
        ByteBuffer aFQ;
        aap aND;
        long bcq = 0;
        int bcr = 0;
        long start;

        a(aap aapVar) throws IOException {
            this.aND = aapVar;
            Kh();
        }

        public void Kh() throws IOException {
            this.aFQ = this.aND.l(this.bcq, Math.min(this.aND.size() - this.bcq, 1048576L));
        }

        boolean Ki() throws IOException {
            if (this.aFQ.limit() - this.bcr >= 3) {
                return this.aFQ.get(this.bcr) == 0 && this.aFQ.get(this.bcr + 1) == 0 && this.aFQ.get(this.bcr + 2) == 1;
            }
            if (this.bcq + this.bcr == this.aND.size()) {
                throw new EOFException();
            }
            throw new RuntimeException("buffer repositioning require");
        }

        boolean Kj() throws IOException {
            if (this.aFQ.limit() - this.bcr >= 3) {
                return this.aFQ.get(this.bcr) == 0 && this.aFQ.get(this.bcr + 1) == 0 && (this.aFQ.get(this.bcr + 2) == 0 || this.aFQ.get(this.bcr + 2) == 1);
            }
            if (this.bcq + this.bcr + 3 > this.aND.size()) {
                return this.bcq + ((long) this.bcr) == this.aND.size();
            }
            this.bcq = this.start;
            this.bcr = 0;
            Kh();
            return Kj();
        }

        void Kk() {
            this.bcr++;
        }

        void Kl() {
            this.bcr += 3;
            this.start = this.bcq + this.bcr;
        }

        public ByteBuffer Km() {
            if (this.start >= this.bcq) {
                this.aFQ.position((int) (this.start - this.bcq));
                ByteBuffer slice = this.aFQ.slice();
                slice.limit((int) (this.bcr - (this.start - this.bcq)));
                return slice;
            }
            throw new RuntimeException("damn! NAL exceeds buffer");
        }
    }
}
