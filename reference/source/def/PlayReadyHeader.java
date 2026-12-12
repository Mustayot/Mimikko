/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agb
 * 原始类名 : PlayReadyHeader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/* compiled from: PlayReadyHeader.java */
/* loaded from: classes3.dex */
public class PlayReadyHeader extends ProtectionSpecificHeader {
    public static UUID bmp = UUID.fromString("9A04F079-9840-4286-AB92-E65BE0885F95");
    private long aQP;
    private List<a> bmq;

    static {
        afu.blY.put(bmp, agb.class);
    }

    @Override // def.afu
    public UUID NP() {
        return bmp;
    }

    @Override // def.afu
    public void H(ByteBuffer byteBuffer) {
        this.aQP = sm.m(byteBuffer);
        this.bmq = a.k(byteBuffer, sm.q(byteBuffer));
    }

    @Override // def.afu
    public ByteBuffer getData() {
        Iterator<a> it = this.bmq.iterator();
        int i = 6;
        while (it.hasNext()) {
            i = i + 4 + it.next().Og().rewind().limit();
        }
        ByteBuffer allocate = ByteBuffer.allocate(i);
        so.c(allocate, i);
        so.e(allocate, this.bmq.size());
        for (a aVar : this.bmq) {
            so.e(allocate, aVar.type);
            so.e(allocate, aVar.Og().limit());
            allocate.put(aVar.Og());
        }
        return allocate;
    }

    public void U(List<a> list) {
        this.bmq = list;
    }

    public List<a> Of() {
        return Collections.unmodifiableList(this.bmq);
    }

    @Override // def.afu
    public String toString() {
        return "PlayReadyHeader{length=" + this.aQP + ", recordCount=" + this.bmq.size() + ", records=" + this.bmq + '}';
    }

    /* compiled from: PlayReadyHeader.java */
    public static abstract class R {
        int type;

        public abstract void H(ByteBuffer byteBuffer);

        public abstract ByteBuffer Og();

        public a(int i) {
            this.type = i;
        }

        public static List<a> k(ByteBuffer byteBuffer, int i) {
            a cVar;
            ArrayList arrayList = new ArrayList(i);
            for (int i2 = 0; i2 < i; i2++) {
                int q = sm.q(byteBuffer);
                int q2 = sm.q(byteBuffer);
                switch (q) {
                    case 1:
                        cVar = new DefaultTaskExecutor();
                        break;
                    case 2:
                        cVar = new C0132a(2);
                        break;
                    case 3:
                        cVar = new ArchTaskExecutor();
                        break;
                    default:
                        cVar = new C0132a(q);
                        break;
                }
                cVar.H((ByteBuffer) byteBuffer.slice().limit(q2));
                byteBuffer.position(byteBuffer.position() + q2);
                arrayList.add(cVar);
            }
            return arrayList;
        }

        public String toString() {
            return "PlayReadyRecord{type=" + this.type + ", length=" + Og().limit() + '}';
        }

        /* compiled from: PlayReadyHeader.java */
        public static class DefaultTaskExecutor extends R {
            String header;

            public c() {
                super(1);
            }

            @Override // def.agb.a
            public void H(ByteBuffer byteBuffer) {
                try {
                    byte[] bArr = new byte[byteBuffer.slice().limit()];
                    byteBuffer.get(bArr);
                    this.header = new String(bArr, "UTF-16LE");
                } catch (UnsupportedEncodingException e) {
                    throw new RuntimeException(e);
                }
            }

            @Override // def.agb.a
            public ByteBuffer Og() {
                try {
                    return ByteBuffer.wrap(this.header.getBytes("UTF-16LE"));
                } catch (UnsupportedEncodingException e) {
                    throw new RuntimeException(e);
                }
            }

            public void db(String str) {
                this.header = str;
            }

            public String Oh() {
                return this.header;
            }

            @Override // def.agb.a
            public String toString() {
                return "RMHeader{length=" + Og().limit() + ", header='" + this.header + "'}";
            }
        }

        /* compiled from: PlayReadyHeader.java */
        public static class ArchTaskExecutor extends R {
            ByteBuffer bmr;

            public b() {
                super(3);
            }

            @Override // def.agb.a
            public void H(ByteBuffer byteBuffer) {
                this.bmr = byteBuffer.duplicate();
            }

            @Override // def.agb.a
            public ByteBuffer Og() {
                return this.bmr;
            }

            @Override // def.agb.a
            public String toString() {
                return "EmeddedLicenseStore{length=" + Og().limit() + '}';
            }
        }

        /* compiled from: PlayReadyHeader.java */
        /* renamed from: def.agb$a$a, reason: collision with other inner class name */
        public static class C0132a extends R {
            ByteBuffer bmr;

            public C0132a(int i) {
                super(i);
            }

            @Override // def.agb.a
            public void H(ByteBuffer byteBuffer) {
                this.bmr = byteBuffer.duplicate();
            }

            @Override // def.agb.a
            public ByteBuffer Og() {
                return this.bmr;
            }
        }
    }
}
