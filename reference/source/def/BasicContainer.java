/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aao
 * 原始类名 : BasicContainer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aao.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.EOFException;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.Channels;
import java.nio.channels.WritableByteChannel;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* compiled from: BasicContainer.java */
/* loaded from: classes3.dex */
public class BasicContainer implements Container, Closeable, Iterator<sv> {
    protected aap aND;
    protected si baq;
    sv bar = null;
    long bas = 0;
    long bat = 0;
    long bau = 0;
    private List<sv> bav = new ArrayList();
    private static final sv bap = new AbstractBox("eof ") { // from class: def.aao.1
        @Override // def.aal
        protected void A(ByteBuffer byteBuffer) {
        }

        @Override // def.aal
        protected void B(ByteBuffer byteBuffer) {
        }

        @Override // def.aal
        protected long BS() {
            return 0L;
        }
    };
    private static ahc aKg = ahc.T(aao.class);

    @Override // def.tb
    public List<sv> Ch() {
        if (this.aND != null && this.bar != bap) {
            return new LazyList(this.bav, this);
        }
        return this.bav;
    }

    @Override // def.tb
    public void F(List<sv> list) {
        this.bav = new ArrayList(list);
        this.bar = bap;
        this.aND = null;
    }

    protected long JE() {
        long j = 0;
        for (int i = 0; i < Ch().size(); i++) {
            j += this.bav.get(i).getSize();
        }
        return j;
    }

    @Override // def.tb
    public <T extends Box> List<T> G(Class<T> cls) {
        List<sv> Ch = Ch();
        ArrayList arrayList = null;
        sv svVar = null;
        for (int i = 0; i < Ch.size(); i++) {
            sv svVar2 = Ch.get(i);
            if (cls.isInstance(svVar2)) {
                if (svVar == null) {
                    svVar = svVar2;
                } else {
                    if (arrayList == null) {
                        arrayList = new ArrayList(2);
                        arrayList.add(svVar);
                    }
                    arrayList.add(svVar2);
                }
            }
        }
        if (arrayList != null) {
            return arrayList;
        }
        if (svVar != null) {
            return Collections.singletonList(svVar);
        }
        return Collections.emptyList();
    }

    @Override // def.tb
    public <T extends Box> List<T> a(Class<T> cls, boolean z) {
        ArrayList arrayList = new ArrayList(2);
        List<sv> Ch = Ch();
        for (int i = 0; i < Ch.size(); i++) {
            sv svVar = Ch.get(i);
            if (cls.isInstance(svVar)) {
                arrayList.add(svVar);
            }
            if (z && (svVar instanceof Container)) {
                arrayList.addAll(((tb) svVar).a(cls, z));
            }
        }
        return arrayList;
    }

    public void b(sv svVar) {
        if (svVar != null) {
            this.bav = new ArrayList(Ch());
            svVar.a(this);
            this.bav.add(svVar);
        }
    }

    public void a(aap aapVar, long j, si siVar) throws IOException {
        this.aND = aapVar;
        long position = aapVar.position();
        this.bat = position;
        this.bas = position;
        aapVar.aO(aapVar.position() + j);
        this.bau = aapVar.position();
        this.baq = siVar;
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (this.bar == bap) {
            return false;
        }
        if (this.bar != null) {
            return true;
        }
        try {
            this.bar = next();
            return true;
        } catch (NoSuchElementException unused) {
            this.bar = bap;
            return false;
        }
    }

    @Override // java.util.Iterator
    /* renamed from: JF, reason: merged with bridge method [inline-methods] */
    public sv next() {
        sv a;
        if (this.bar != null && this.bar != bap) {
            sv svVar = this.bar;
            this.bar = null;
            return svVar;
        }
        if (this.aND == null || this.bas >= this.bau) {
            this.bar = bap;
            throw new NoSuchElementException();
        }
        try {
            synchronized (this.aND) {
                this.aND.aO(this.bas);
                a = this.baq.a(this.aND, this);
                this.bas = this.aND.position();
            }
            return a;
        } catch (EOFException unused) {
            throw new NoSuchElementException();
        } catch (IOException unused2) {
            throw new NoSuchElementException();
        }
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append("[");
        for (int i = 0; i < this.bav.size(); i++) {
            if (i > 0) {
                sb.append(";");
            }
            sb.append(this.bav.get(i).toString());
        }
        sb.append("]");
        return sb.toString();
    }

    @Override // def.tb
    public final void b(WritableByteChannel writableByteChannel) throws IOException {
        Iterator<sv> it = Ch().iterator();
        while (it.hasNext()) {
            it.next().a(writableByteChannel);
        }
    }

    @Override // def.tb
    public ByteBuffer k(long j, long j2) throws IOException {
        ByteBuffer l;
        if (this.aND != null) {
            synchronized (this.aND) {
                l = this.aND.l(this.bat + j, j2);
            }
            return l;
        }
        ByteBuffer allocate = ByteBuffer.allocate(agv.bA(j2));
        long j3 = j + j2;
        long j4 = 0;
        for (sv svVar : this.bav) {
            long size = svVar.getSize() + j4;
            if (size > j && j4 < j3) {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                WritableByteChannel newChannel = Channels.newChannel(byteArrayOutputStream);
                svVar.a(newChannel);
                newChannel.close();
                if (j4 >= j && size <= j3) {
                    allocate.put(byteArrayOutputStream.toByteArray());
                } else if (j4 < j && size > j3) {
                    long j5 = j - j4;
                    allocate.put(byteArrayOutputStream.toByteArray(), agv.bA(j5), agv.bA((svVar.getSize() - j5) - (size - j3)));
                } else if (j4 < j && size <= j3) {
                    long j6 = j - j4;
                    allocate.put(byteArrayOutputStream.toByteArray(), agv.bA(j6), agv.bA(svVar.getSize() - j6));
                } else if (j4 >= j && size > j3) {
                    allocate.put(byteArrayOutputStream.toByteArray(), 0, agv.bA(svVar.getSize() - (size - j3)));
                }
            }
            j4 = size;
        }
        return (ByteBuffer) allocate.rewind();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aND.close();
    }
}
