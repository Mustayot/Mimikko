/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.abt
 * 原始类名 : H265TrackImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/abt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.googlecode.mp4parser.authoring.tracks.c;
import def.HevcDecoderConfigurationRecord;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.Channels;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* compiled from: H265TrackImpl.java */
/* loaded from: classes3.dex */
public class H265TrackImpl extends com.googlecode.mp4parser.authoring.tracks.c implements NalUnitTypes {
    uk bcu;
    ArrayList<ByteBuffer> bfY;
    ArrayList<ByteBuffer> bfZ;
    ArrayList<ByteBuffer> bga;
    ArrayList<abd> bgb;

    @Override // def.abf
    public uk Dk() {
        return null;
    }

    @Override // def.abf
    public String getHandler() {
        return "vide";
    }

    public abt(aap aapVar) throws IOException {
        super(aapVar);
        this.bfY = new ArrayList<>();
        this.bfZ = new ArrayList<>();
        this.bga = new ArrayList<>();
        this.bgb = new ArrayList<>();
        ArrayList arrayList = new ArrayList();
        c.a aVar = new DefaultTaskExecutor.a(aapVar);
        boolean[] zArr = new boolean[1];
        boolean[] zArr2 = {true};
        while (true) {
            ByteBuffer a = a(aVar);
            if (a != null) {
                abu R = R(a);
                if (zArr[0]) {
                    if (a(R)) {
                        if ((a.get(2) & byx.MIN_VALUE) != 0) {
                            a(arrayList, zArr, zArr2);
                        }
                    } else {
                        switch (R.bfu) {
                            case 32:
                            case 33:
                            case 34:
                            case 35:
                            case 36:
                            case 37:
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
                                a(arrayList, zArr, zArr2);
                                break;
                        }
                    }
                }
                int i = R.bfu;
                if (i != 39) {
                    switch (i) {
                        case 32:
                            a.position(2);
                            this.bga.add(a.slice());
                            System.err.println("Stored VPS");
                            break;
                        case 33:
                            a.position(2);
                            this.bfY.add(a.slice());
                            a.position(1);
                            new SequenceParameterSetRbsp(Channels.newInputStream(new ByteBufferByteChannel(a.slice())));
                            System.err.println("Stored SPS");
                            break;
                        case 34:
                            a.position(2);
                            this.bfZ.add(a.slice());
                            System.err.println("Stored PPS");
                            break;
                    }
                } else {
                    new SEIMessage(new BitReaderBuffer(a.slice()));
                }
                switch (R.bfu) {
                    case 32:
                    case 33:
                    case 34:
                    case 35:
                    case 36:
                    case 37:
                    case 38:
                        break;
                    default:
                        System.err.println("Adding " + R.bfu);
                        arrayList.add(a);
                        break;
                }
                if (a(R)) {
                    switch (R.bfu) {
                        case 19:
                        case 20:
                            zArr2[0] = zArr2[0] & true;
                            break;
                        default:
                            zArr2[0] = false;
                            break;
                    }
                }
                zArr[0] = zArr[0] | a(R);
            } else {
                this.bcu = KG();
                this.baP = new long[this.bgb.size()];
                Ka().ai(25L);
                Arrays.fill(this.baP, 1L);
                return;
            }
        }
    }

    private uk KG() {
        this.bcu = new SampleDescriptionBox();
        wl wlVar = new VisualSampleEntry(wl.aOw);
        wlVar.eh(1);
        wlVar.eq(24);
        wlVar.ep(1);
        wlVar.n(72.0d);
        wlVar.o(72.0d);
        wlVar.setWidth(640);
        wlVar.setHeight(480);
        wlVar.bC("HEVC Coding");
        bmu bmuVar = new HevcConfigurationBox();
        bmv.a aVar = new HevcDecoderConfigurationRecord.a();
        aVar.dyV = true;
        aVar.dyX = 33;
        aVar.dyY = new ArrayList();
        Iterator<ByteBuffer> it = this.bfY.iterator();
        while (it.hasNext()) {
            aVar.dyY.add(M(it.next()));
        }
        bmv.a aVar2 = new HevcDecoderConfigurationRecord.a();
        aVar2.dyV = true;
        aVar2.dyX = 34;
        aVar2.dyY = new ArrayList();
        Iterator<ByteBuffer> it2 = this.bfZ.iterator();
        while (it2.hasNext()) {
            aVar2.dyY.add(M(it2.next()));
        }
        bmv.a aVar3 = new HevcDecoderConfigurationRecord.a();
        aVar3.dyV = true;
        aVar3.dyX = 34;
        aVar3.dyY = new ArrayList();
        Iterator<ByteBuffer> it3 = this.bga.iterator();
        while (it3.hasNext()) {
            aVar3.dyY.add(M(it3.next()));
        }
        bmuVar.KB().addAll(Arrays.asList(aVar, aVar3, aVar2));
        wlVar.b(bmuVar);
        this.bcu.b(wlVar);
        return this.bcu;
    }

    public void a(List<ByteBuffer> list, boolean[] zArr, boolean[] zArr2) {
        this.bgb.add(Q(list));
        System.err.print("Create AU from " + list.size() + " NALs");
        if (zArr2[0]) {
            System.err.println("  IDR");
        } else {
            System.err.println();
        }
        zArr[0] = false;
        zArr2[0] = true;
        list.clear();
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.bgb;
    }

    boolean a(abu abuVar) {
        return abuVar.bfu >= 0 && abuVar.bfu <= 31;
    }

    public abu R(ByteBuffer byteBuffer) {
        byteBuffer.position(0);
        int p = sm.p(byteBuffer);
        abu abuVar = new NalUnitHeader();
        abuVar.bft = (32768 & p) >> 15;
        abuVar.bfu = (p & 32256) >> 9;
        abuVar.bfv = (p & 504) >> 3;
        abuVar.bfw = p & 7;
        return abuVar;
    }

    public static void main(String[] strArr) throws IOException {
        abt abtVar = new H265TrackImpl(new FileDataSourceImpl("c:\\content\\test-UHD-HEVC_01_FMV_Med_track1.hvc"));
        abb abbVar = new Movie();
        abbVar.a(abtVar);
        new DefaultMp4Builder().a(abbVar).b(new FileOutputStream("output.mp4").getChannel());
    }
}
