/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abr
 * 原始类名 : DefaultMp4SampleList
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.SampleToChunkBox;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.AbstractList;
import java.util.ArrayList;
import java.util.List;

/* compiled from: DefaultMp4SampleList.java */
/* loaded from: classes3.dex */
public class DefaultMp4SampleList extends AbstractList<abd> {
    private static final long bbt = 268435456;
    long[] aKw;
    ux baM;
    int bbA = 0;
    tb bbu;
    ByteBuffer[][] bbv;
    int[] bbw;
    long[] bbx;
    long[][] bby;
    ul bbz;

    public abr(long j, tb tbVar) {
        int i;
        this.baM = null;
        this.bbv = null;
        int i2 = 0;
        this.bbu = tbVar;
        for (ux uxVar : ((tz) tbVar.G(tz.class).get(0)).G(ux.class)) {
            if (uxVar.DI().DK() == j) {
                this.baM = uxVar;
            }
        }
        if (this.baM == null) {
            throw new RuntimeException("This MP4 does not contain track " + j);
        }
        this.aKw = this.baM.CF().Dn().BX();
        this.bbx = new long[this.aKw.length];
        this.bbv = new ByteBuffer[this.aKw.length][];
        this.bby = new long[this.aKw.length][];
        this.bbz = this.baM.CF().Dl();
        List<un.a> Cg = this.baM.CF().Dm().Cg();
        un.a[] aVarArr = (un.a[]) Cg.toArray(new SampleToChunkBox.a[Cg.size()]);
        un.a aVar = aVarArr[0];
        long Ds = aVar.Ds();
        int bA = agv.bA(aVar.Dt());
        int size = size();
        int i3 = bA;
        int i4 = 0;
        int i5 = 1;
        int i6 = 0;
        int i7 = 1;
        do {
            i4++;
            if (i4 == Ds) {
                if (aVarArr.length > i5) {
                    un.a aVar2 = aVarArr[i5];
                    i6 = i3;
                    i3 = agv.bA(aVar2.Dt());
                    i5++;
                    Ds = aVar2.Ds();
                } else {
                    i6 = i3;
                    i3 = -1;
                    Ds = bzw.MAX_VALUE;
                }
            }
            this.bby[i4 - 1] = new long[i6];
            i7 += i6;
        } while (i7 <= size);
        this.bbw = new int[i4 + 1];
        un.a aVar3 = aVarArr[0];
        long Ds2 = aVar3.Ds();
        int i8 = 1;
        int i9 = 1;
        int i10 = 0;
        int bA2 = agv.bA(aVar3.Dt());
        int i11 = 0;
        while (true) {
            i = i11 + 1;
            this.bbw[i11] = i8;
            if (i == Ds2) {
                if (aVarArr.length > i9) {
                    int i12 = i9 + 1;
                    un.a aVar4 = aVarArr[i9];
                    int bA3 = agv.bA(aVar4.Dt());
                    Ds2 = aVar4.Ds();
                    i9 = i12;
                    i10 = bA2;
                    bA2 = bA3;
                } else {
                    i10 = bA2;
                    bA2 = -1;
                    Ds2 = bzw.MAX_VALUE;
                }
            }
            i8 += i10;
            if (i8 > size) {
                break;
            } else {
                i11 = i;
            }
        }
        this.bbw[i] = Integer.MAX_VALUE;
        long j2 = 0;
        for (int i13 = 1; i13 <= this.bbz.Di(); i13++) {
            while (i13 == this.bbw[i2]) {
                i2++;
                j2 = 0;
            }
            long[] jArr = this.bbx;
            int i14 = i2 - 1;
            int i15 = i13 - 1;
            jArr[i14] = jArr[i14] + this.bbz.dD(i15);
            this.bby[i14][i13 - this.bbw[i14]] = j2;
            j2 += this.bbz.dD(i15);
        }
    }

    synchronized int fx(int i) {
        int i2 = i + 1;
        if (i2 >= this.bbw[this.bbA] && i2 < this.bbw[this.bbA + 1]) {
            return this.bbA;
        }
        if (i2 < this.bbw[this.bbA]) {
            this.bbA = 0;
            while (this.bbw[this.bbA + 1] <= i2) {
                this.bbA++;
            }
            return this.bbA;
        }
        this.bbA++;
        while (this.bbw[this.bbA + 1] <= i2) {
            this.bbA++;
        }
        return this.bbA;
    }

    @Override // java.util.AbstractList, java.util.List
    /* renamed from: eg, reason: merged with bridge method [inline-methods] */
    public abd get(int i) {
        final ByteBuffer byteBuffer;
        long j;
        if (i >= this.bbz.Di()) {
            throw new IndexOutOfBoundsException();
        }
        int fx = fx(i);
        int i2 = this.bbw[fx] - 1;
        long j2 = fx;
        long j3 = this.aKw[agv.bA(j2)];
        long[] jArr = this.bby[agv.bA(j2)];
        long j4 = jArr[i - i2];
        ByteBuffer[] byteBufferArr = this.bbv[agv.bA(j2)];
        if (byteBufferArr == null) {
            ArrayList arrayList = new ArrayList();
            long j5 = 0;
            int i3 = 0;
            while (i3 < jArr.length) {
                try {
                    long j6 = j2;
                    if ((jArr[i3] + this.bbz.dD(i3 + i2)) - j5 > bbt) {
                        j = j4;
                        arrayList.add(this.bbu.k(j3 + j5, jArr[i3] - j5));
                        j5 = jArr[i3];
                    } else {
                        j = j4;
                    }
                    i3++;
                    j2 = j6;
                    j4 = j;
                } catch (IOException e) {
                    throw new IndexOutOfBoundsException(e.getMessage());
                }
            }
            arrayList.add(this.bbu.k(j3 + j5, (-j5) + jArr[jArr.length - 1] + this.bbz.dD((i2 + jArr.length) - 1)));
            byteBufferArr = (ByteBuffer[]) arrayList.toArray(new ByteBuffer[arrayList.size()]);
            this.bbv[agv.bA(j2)] = byteBufferArr;
        }
        int length = byteBufferArr.length;
        final long j7 = j4;
        int i4 = 0;
        while (true) {
            if (i4 >= length) {
                byteBuffer = null;
                break;
            }
            byteBuffer = byteBufferArr[i4];
            if (j7 < byteBuffer.limit()) {
                break;
            }
            j7 -= byteBuffer.limit();
            i4++;
        }
        final long dD = this.bbz.dD(i);
        return new Sample() { // from class: def.abr.1
            @Override // def.abd
            public void c(WritableByteChannel writableByteChannel) throws IOException {
                writableByteChannel.write(asByteBuffer());
            }

            @Override // def.abd
            public long getSize() {
                return dD;
            }

            @Override // def.abd
            public ByteBuffer asByteBuffer() {
                return (ByteBuffer) ((ByteBuffer) byteBuffer.position(agv.bA(j7))).slice().limit(agv.bA(dD));
            }

            public String toString() {
                return "DefaultMp4Sample(size:" + dD + ")";
            }
        };
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public int size() {
        return agv.bA(this.baM.CF().Dl().Di());
    }
}
