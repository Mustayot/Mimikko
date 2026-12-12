/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmt
 * 原始类名 : AvcDecoderConfigurationRecord
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.ByteArrayInputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: AvcDecoderConfigurationRecord.java */
/* loaded from: classes3.dex */
public class AvcDecoderConfigurationRecord {
    public int dyj;
    public int dyk;
    public int dyl;
    public int dym;
    public int dyn;
    public List<byte[]> dyo;
    public List<byte[]> dyp;
    public boolean dyq;
    public int dyr;
    public int dys;
    public int dyt;
    public List<byte[]> dyu;
    public int dyv;
    public int dyw;
    public int dyx;
    public int dyy;
    public int dyz;

    public bmt() {
        this.dyo = new ArrayList();
        this.dyp = new ArrayList();
        this.dyq = true;
        this.dyr = 1;
        this.dys = 0;
        this.dyt = 0;
        this.dyu = new ArrayList();
        this.dyv = 63;
        this.dyw = 7;
        this.dyx = 31;
        this.dyy = 31;
        this.dyz = 31;
    }

    public bmt(ByteBuffer byteBuffer) {
        this.dyo = new ArrayList();
        this.dyp = new ArrayList();
        this.dyq = true;
        this.dyr = 1;
        this.dys = 0;
        this.dyt = 0;
        this.dyu = new ArrayList();
        this.dyv = 63;
        this.dyw = 7;
        this.dyx = 31;
        this.dyy = 31;
        this.dyz = 31;
        this.dyj = sm.r(byteBuffer);
        this.dyk = sm.r(byteBuffer);
        this.dyl = sm.r(byteBuffer);
        this.dym = sm.r(byteBuffer);
        aev aevVar = new BitReaderBuffer(byteBuffer);
        this.dyv = aevVar.gK(6);
        this.dyn = aevVar.gK(2);
        this.dyw = aevVar.gK(3);
        int gK = aevVar.gK(5);
        for (int i = 0; i < gK; i++) {
            byte[] bArr = new byte[sm.p(byteBuffer)];
            byteBuffer.get(bArr);
            this.dyo.add(bArr);
        }
        long r = sm.r(byteBuffer);
        for (int i2 = 0; i2 < r; i2++) {
            byte[] bArr2 = new byte[sm.p(byteBuffer)];
            byteBuffer.get(bArr2);
            this.dyp.add(bArr2);
        }
        if (byteBuffer.remaining() < 4) {
            this.dyq = false;
        }
        if (this.dyq && (this.dyk == 100 || this.dyk == 110 || this.dyk == 122 || this.dyk == 144)) {
            aev aevVar2 = new BitReaderBuffer(byteBuffer);
            this.dyx = aevVar2.gK(6);
            this.dyr = aevVar2.gK(2);
            this.dyy = aevVar2.gK(5);
            this.dys = aevVar2.gK(3);
            this.dyz = aevVar2.gK(5);
            this.dyt = aevVar2.gK(3);
            long r2 = sm.r(byteBuffer);
            for (int i3 = 0; i3 < r2; i3++) {
                byte[] bArr3 = new byte[sm.p(byteBuffer)];
                byteBuffer.get(bArr3);
                this.dyu.add(bArr3);
            }
            return;
        }
        this.dyr = -1;
        this.dys = -1;
        this.dyt = -1;
    }

    public void B(ByteBuffer byteBuffer) {
        so.f(byteBuffer, this.dyj);
        so.f(byteBuffer, this.dyk);
        so.f(byteBuffer, this.dyl);
        so.f(byteBuffer, this.dym);
        aew aewVar = new BitWriterBuffer(byteBuffer);
        aewVar.aS(this.dyv, 6);
        aewVar.aS(this.dyn, 2);
        aewVar.aS(this.dyw, 3);
        aewVar.aS(this.dyp.size(), 5);
        for (byte[] bArr : this.dyo) {
            so.d(byteBuffer, bArr.length);
            byteBuffer.put(bArr);
        }
        so.f(byteBuffer, this.dyp.size());
        for (byte[] bArr2 : this.dyp) {
            so.d(byteBuffer, bArr2.length);
            byteBuffer.put(bArr2);
        }
        if (this.dyq) {
            if (this.dyk == 100 || this.dyk == 110 || this.dyk == 122 || this.dyk == 144) {
                aew aewVar2 = new BitWriterBuffer(byteBuffer);
                aewVar2.aS(this.dyx, 6);
                aewVar2.aS(this.dyr, 2);
                aewVar2.aS(this.dyy, 5);
                aewVar2.aS(this.dys, 3);
                aewVar2.aS(this.dyz, 5);
                aewVar2.aS(this.dyt, 3);
                for (byte[] bArr3 : this.dyu) {
                    so.d(byteBuffer, bArr3.length);
                    byteBuffer.put(bArr3);
                }
            }
        }
    }

    public long BS() {
        long j = 6;
        while (this.dyo.iterator().hasNext()) {
            j = j + 2 + r0.next().length;
        }
        long j2 = j + 1;
        while (this.dyp.iterator().hasNext()) {
            j2 = j2 + 2 + r3.next().length;
        }
        if (this.dyq && (this.dyk == 100 || this.dyk == 110 || this.dyk == 122 || this.dyk == 144)) {
            j2 += 4;
            while (this.dyu.iterator().hasNext()) {
                j2 = j2 + 2 + r0.next().length;
            }
        }
        return j2;
    }

    public String[] Mp() {
        ArrayList arrayList = new ArrayList();
        for (byte[] bArr : this.dyp) {
            try {
                arrayList.add(agj.r(new ByteArrayInputStream(bArr, 1, bArr.length - 1)).toString());
            } catch (IOException e) {
                throw new RuntimeException(e);
            }
        }
        return (String[]) arrayList.toArray(new String[arrayList.size()]);
    }

    public String[] Mo() {
        String str;
        ArrayList arrayList = new ArrayList();
        for (byte[] bArr : this.dyo) {
            try {
                str = agm.s(new com.googlecode.mp4parser.authoring.tracks.k(new ByteArrayInputStream(bArr, 1, bArr.length - 1))).toString();
            } catch (IOException unused) {
                str = "not parsable";
            }
            arrayList.add(str);
        }
        return (String[]) arrayList.toArray(new String[arrayList.size()]);
    }

    public List<String> Mq() {
        ArrayList arrayList = new ArrayList(this.dyo.size());
        Iterator<byte[]> it = this.dyo.iterator();
        while (it.hasNext()) {
            arrayList.add(sk.z(it.next()));
        }
        return arrayList;
    }

    public List<String> Mr() {
        ArrayList arrayList = new ArrayList(this.dyu.size());
        Iterator<byte[]> it = this.dyu.iterator();
        while (it.hasNext()) {
            arrayList.add(sk.z(it.next()));
        }
        return arrayList;
    }

    public List<String> Ms() {
        ArrayList arrayList = new ArrayList(this.dyp.size());
        Iterator<byte[]> it = this.dyp.iterator();
        while (it.hasNext()) {
            arrayList.add(sk.z(it.next()));
        }
        return arrayList;
    }

    public String toString() {
        return "AvcDecoderConfigurationRecord{configurationVersion=" + this.dyj + ", avcProfileIndication=" + this.dyk + ", profileCompatibility=" + this.dyl + ", avcLevelIndication=" + this.dym + ", lengthSizeMinusOne=" + this.dyn + ", hasExts=" + this.dyq + ", chromaFormat=" + this.dyr + ", bitDepthLumaMinus8=" + this.dys + ", bitDepthChromaMinus8=" + this.dyt + ", lengthSizeMinusOnePaddingBits=" + this.dyv + ", numberOfSequenceParameterSetsPaddingBits=" + this.dyw + ", chromaFormatPaddingBits=" + this.dyx + ", bitDepthLumaMinus8PaddingBits=" + this.dyy + ", bitDepthChromaMinus8PaddingBits=" + this.dyz + '}';
    }
}
