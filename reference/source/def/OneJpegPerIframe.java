/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aca
 * 原始类名 : OneJpegPerIframe
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aca.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.awt.image.BufferedImage;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.nio.ByteBuffer;
import java.nio.channels.FileChannel;
import java.nio.channels.WritableByteChannel;
import java.util.AbstractList;
import java.util.Arrays;
import java.util.List;
import javax.imageio.ImageIO;

/* compiled from: OneJpegPerIframe.java */
/* loaded from: classes3.dex */
public class OneJpegPerIframe extends AbstractTrack {
    long[] baR;
    abg baT;
    long[] bcU;
    uk bcu;
    File[] bhe;

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
    }

    @Override // def.abf
    public String getHandler() {
        return "vide";
    }

    public aca(String str, File[] fileArr, abf abfVar) throws IOException {
        super(str);
        this.baT = new TrackMetaData();
        this.bhe = fileArr;
        if (abfVar.JK().length != fileArr.length) {
            throw new RuntimeException("Number of sync samples doesn't match the number of stills (" + abfVar.JK().length + " vs. " + fileArr.length + ")");
        }
        BufferedImage read = ImageIO.read(fileArr[0]);
        this.baT.l(read.getWidth());
        this.baT.m(read.getHeight());
        this.baT.ai(abfVar.Ka().CE());
        long[] JZ = abfVar.JZ();
        long[] JK = abfVar.JK();
        this.bcU = new long[JK.length];
        long j = 0;
        boolean z = true;
        long j2 = 0;
        int i = 1;
        for (int i2 = 1; i2 < JZ.length; i2++) {
            if (i < JK.length && i2 == JK[i]) {
                this.bcU[i - 1] = j2;
                i++;
                j2 = 0;
            }
            j2 += JZ[i2];
        }
        this.bcU[this.bcU.length - 1] = j2;
        this.bcu = new SampleDescriptionBox();
        wl wlVar = new VisualSampleEntry(wl.aMD);
        this.bcu.b(wlVar);
        aer aerVar = new ESDescriptorBox();
        aerVar.C(ByteBuffer.wrap(sk.bj("038080801B000100048080800D6C11000000000A1CB4000A1CB4068080800102")));
        aerVar.a((afa) aff.f(-1, ByteBuffer.wrap(sk.bj("038080801B000100048080800D6C11000000000A1CB4000A1CB4068080800102"))));
        wlVar.b(aerVar);
        this.baR = new long[fileArr.length];
        int i3 = 0;
        while (i3 < this.baR.length) {
            int i4 = i3 + 1;
            this.baR[i3] = i4;
            i3 = i4;
        }
        double d = 0.0d;
        boolean z2 = true;
        for (aba abaVar : abfVar.JN()) {
            if (abaVar.Ck() == -1 && !z) {
                throw new RuntimeException("Cannot accept edit list for processing (1)");
            }
            if (abaVar.Ck() >= 0 && !z2) {
                throw new RuntimeException("Cannot accept edit list for processing (2)");
            }
            if (abaVar.Ck() == -1) {
                d += abaVar.JW();
            } else {
                double Ck = abaVar.Ck();
                double JV = abaVar.JV();
                Double.isNaN(Ck);
                Double.isNaN(JV);
                d -= Ck / JV;
                z2 = false;
                z = false;
            }
        }
        if (abfVar.JJ() != null && abfVar.JJ().size() > 0) {
            int[] copyOfRange = Arrays.copyOfRange(ta.E(abfVar.JJ()), 0, 50);
            for (int i5 = 0; i5 < copyOfRange.length; i5++) {
                copyOfRange[i5] = (int) (copyOfRange[i5] + j);
                j += abfVar.JZ()[i5];
            }
            Arrays.sort(copyOfRange);
            double d2 = copyOfRange[0];
            double CE = abfVar.Ka().CE();
            Double.isNaN(d2);
            Double.isNaN(CE);
            d += d2 / CE;
        }
        if (d < 0.0d) {
            List<aba> JN = JN();
            double CE2 = Ka().CE();
            Double.isNaN(CE2);
            long j3 = (long) ((-d) * CE2);
            long CE3 = Ka().CE();
            double duration = getDuration();
            double CE4 = Ka().CE();
            Double.isNaN(duration);
            Double.isNaN(CE4);
            JN.add(new Edit(j3, CE3, 1.0d, duration / CE4));
            return;
        }
        if (d > 0.0d) {
            JN().add(new Edit(-1L, Ka().CE(), 1.0d, d));
            List<aba> JN2 = JN();
            long CE5 = Ka().CE();
            double duration2 = getDuration();
            double CE6 = Ka().CE();
            Double.isNaN(duration2);
            Double.isNaN(CE6);
            JN2.add(new Edit(0L, CE5, 1.0d, duration2 / CE6));
        }
    }

    @Override // def.abf
    public uk Dk() {
        return this.bcu;
    }

    @Override // def.abf
    public long[] JZ() {
        return this.bcU;
    }

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    @Override // def.aay, def.abf
    public long[] JK() {
        return this.baR;
    }

    @Override // def.abf
    public List<abd> JY() {
        return new AbstractList<abd>() { // from class: def.aca.1
            @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
            public int size() {
                return aca.this.bhe.length;
            }

            @Override // java.util.AbstractList, java.util.List
            /* renamed from: eg, reason: merged with bridge method [inline-methods] */
            public abd get(final int i) {
                return new Sample() { // from class: def.aca.1.1
                    ByteBuffer bhg = null;

                    @Override // def.abd
                    public void c(WritableByteChannel writableByteChannel) throws IOException {
                        RandomAccessFile randomAccessFile = new RandomAccessFile(aca.this.bhe[i], "r");
                        randomAccessFile.getChannel().transferTo(0L, randomAccessFile.length(), writableByteChannel);
                        randomAccessFile.close();
                    }

                    @Override // def.abd
                    public long getSize() {
                        return aca.this.bhe[i].length();
                    }

                    @Override // def.abd
                    public ByteBuffer asByteBuffer() {
                        if (this.bhg == null) {
                            try {
                                RandomAccessFile randomAccessFile = new RandomAccessFile(aca.this.bhe[i], "r");
                                this.bhg = randomAccessFile.getChannel().map(FileChannel.MapMode.READ_ONLY, 0L, randomAccessFile.length());
                            } catch (IOException e) {
                                throw new RuntimeException(e);
                            }
                        }
                        return this.bhg;
                    }
                };
            }
        };
    }
}
