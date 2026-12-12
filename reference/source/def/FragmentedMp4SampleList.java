/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abs
 * 原始类名 : FragmentedMp4SampleList
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.TrackRunBox;
import java.io.IOException;
import java.lang.ref.SoftReference;
import java.lang.reflect.Array;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.AbstractList;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: FragmentedMp4SampleList.java */
/* loaded from: classes3.dex */
public class FragmentedMp4SampleList extends AbstractList<abd> {
    ux baM;
    sl[] baN;
    vw bbF;
    private SoftReference<abd>[] bbG;
    private List<vy> bbH;
    private int[] bbJ;
    tb bbu;
    private Map<wb, SoftReference<ByteBuffer>> bbI = new HashMap();
    private int bbK = -1;

    public abs(long j, tb tbVar, sl... slVarArr) {
        this.baM = null;
        this.bbF = null;
        this.bbu = tbVar;
        this.baN = slVarArr;
        for (ux uxVar : ahf.b(tbVar, "moov[0]/trak")) {
            if (uxVar.DI().DK() == j) {
                this.baM = uxVar;
            }
        }
        if (this.baM == null) {
            throw new RuntimeException("This MP4 does not contain track " + j);
        }
        for (vw vwVar : ahf.b(tbVar, "moov[0]/mvex[0]/trex")) {
            if (vwVar.DK() == this.baM.DI().DK()) {
                this.bbF = vwVar;
            }
        }
        this.bbG = (SoftReference[]) Array.newInstance((Class<?>) SoftReference.class, size());
        Ke();
    }

    private List<vy> Ke() {
        if (this.bbH != null) {
            return this.bbH;
        }
        ArrayList arrayList = new ArrayList();
        Iterator it = this.bbu.G(vq.class).iterator();
        while (it.hasNext()) {
            for (vy vyVar : ((vq) it.next()).G(vy.class)) {
                if (vyVar.EA().DK() == this.baM.DI().DK()) {
                    arrayList.add(vyVar);
                }
            }
        }
        if (this.baN != null) {
            for (sl slVar : this.baN) {
                Iterator it2 = slVar.G(vq.class).iterator();
                while (it2.hasNext()) {
                    for (vy vyVar2 : ((vq) it2.next()).G(vy.class)) {
                        if (vyVar2.EA().DK() == this.baM.DI().DK()) {
                            arrayList.add(vyVar2);
                        }
                    }
                }
            }
        }
        this.bbH = arrayList;
        this.bbJ = new int[this.bbH.size()];
        int i = 1;
        for (int i2 = 0; i2 < this.bbH.size(); i2++) {
            this.bbJ[i2] = i;
            i += a(this.bbH.get(i2));
        }
        return arrayList;
    }

    private int a(vy vyVar) {
        List<sv> Ch = vyVar.Ch();
        int i = 0;
        for (int i2 = 0; i2 < Ch.size(); i2++) {
            sv svVar = Ch.get(i2);
            if (svVar instanceof TrackRunBox) {
                i += agv.bA(((wb) svVar).Di());
            }
        }
        return i;
    }

    @Override // java.util.AbstractList, java.util.List
    /* renamed from: eg, reason: merged with bridge method [inline-methods] */
    public abd get(int i) {
        long j;
        final ByteBuffer byteBuffer;
        long Ew;
        abd abdVar;
        if (this.bbG[i] != null && (abdVar = this.bbG[i].get()) != null) {
            return abdVar;
        }
        int i2 = i + 1;
        int length = this.bbJ.length;
        do {
            length--;
        } while (i2 - this.bbJ[length] < 0);
        vy vyVar = this.bbH.get(length);
        int i3 = i2 - this.bbJ[length];
        vq vqVar = (vq) vyVar.BV();
        int i4 = 0;
        for (sv svVar : vyVar.Ch()) {
            if (svVar instanceof TrackRunBox) {
                wb wbVar = (wb) svVar;
                int i5 = i3 - i4;
                if (wbVar.Cg().size() < i5) {
                    i4 += wbVar.Cg().size();
                } else {
                    List<wb.a> Cg = wbVar.Cg();
                    vz EA = vyVar.EA();
                    boolean EU = wbVar.EU();
                    boolean EE = EA.EE();
                    long j2 = 0;
                    if (EU) {
                        j = 0;
                    } else {
                        if (EE) {
                            Ew = EA.Ew();
                        } else {
                            if (this.bbF == null) {
                                throw new RuntimeException("File doesn't contain trex box but track fragments aren't fully self contained. Cannot determine sample size.");
                            }
                            Ew = this.bbF.Ew();
                        }
                        j = Ew;
                    }
                    SoftReference<ByteBuffer> softReference = this.bbI.get(wbVar);
                    ByteBuffer byteBuffer2 = softReference != null ? softReference.get() : null;
                    if (byteBuffer2 == null) {
                        tb tbVar = vqVar;
                        if (EA.EB()) {
                            j2 = 0 + EA.EG();
                            tbVar = vqVar.BV();
                        }
                        if (wbVar.ES()) {
                            j2 += wbVar.EY();
                        }
                        Iterator<wb.a> it = Cg.iterator();
                        int i6 = 0;
                        while (it.hasNext()) {
                            i6 = EU ? (int) (i6 + it.next().getSampleSize()) : (int) (i6 + j);
                        }
                        try {
                            ByteBuffer k = tbVar.k(j2, i6);
                            this.bbI.put(wbVar, new SoftReference<>(k));
                            byteBuffer = k;
                        } catch (IOException e) {
                            throw new RuntimeException(e);
                        }
                    } else {
                        byteBuffer = byteBuffer2;
                    }
                    final int i7 = 0;
                    for (int i8 = 0; i8 < i5; i8++) {
                        i7 = EU ? (int) (i7 + Cg.get(i8).getSampleSize()) : (int) (i7 + j);
                    }
                    final long sampleSize = EU ? Cg.get(i5).getSampleSize() : j;
                    abd abdVar2 = new Sample() { // from class: def.abs.1
                        @Override // def.abd
                        public void c(WritableByteChannel writableByteChannel) throws IOException {
                            writableByteChannel.write(asByteBuffer());
                        }

                        @Override // def.abd
                        public long getSize() {
                            return sampleSize;
                        }

                        @Override // def.abd
                        public ByteBuffer asByteBuffer() {
                            return (ByteBuffer) ((ByteBuffer) byteBuffer.position(i7)).slice().limit(agv.bA(sampleSize));
                        }
                    };
                    this.bbG[i] = new SoftReference<>(abdVar2);
                    return abdVar2;
                }
            }
        }
        throw new RuntimeException("Couldn't find sample in the traf I was looking");
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public int size() {
        if (this.bbK != -1) {
            return this.bbK;
        }
        Iterator it = this.bbu.G(vq.class).iterator();
        int i = 0;
        while (it.hasNext()) {
            for (vy vyVar : ((vq) it.next()).G(vy.class)) {
                if (vyVar.EA().DK() == this.baM.DI().DK()) {
                    i = (int) (i + ((wb) vyVar.G(wb.class).get(0)).Di());
                }
            }
        }
        for (sl slVar : this.baN) {
            Iterator it2 = slVar.G(vq.class).iterator();
            while (it2.hasNext()) {
                for (vy vyVar2 : ((vq) it2.next()).G(vy.class)) {
                    if (vyVar2.EA().DK() == this.baM.DI().DK()) {
                        i = (int) (i + ((wb) vyVar2.G(wb.class).get(0)).Di());
                    }
                }
            }
        }
        this.bbK = i;
        return i;
    }
}
