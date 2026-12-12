/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.tl
 * 原始类名 : FreeBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/tl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.channels.WritableByteChannel;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: FreeBox.java */
/* loaded from: classes.dex */
public class FreeBox implements Box {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    public static final String TYPE = "free";
    ByteBuffer aET;
    List<sv> aKQ;
    private tb aKR;
    private long offset;

    @Override // def.sv
    public String getType() {
        return TYPE;
    }

    public tl() {
        this.aKQ = new LinkedList();
        this.aET = ByteBuffer.wrap(new byte[0]);
    }

    public tl(int i) {
        this.aKQ = new LinkedList();
        this.aET = ByteBuffer.allocate(i);
    }

    @Override // def.sv
    public long BW() {
        return this.offset;
    }

    public ByteBuffer getData() {
        if (this.aET != null) {
            return (ByteBuffer) this.aET.duplicate().rewind();
        }
        return null;
    }

    public void C(ByteBuffer byteBuffer) {
        this.aET = byteBuffer;
    }

    @Override // def.sv
    public void a(WritableByteChannel writableByteChannel) throws IOException {
        Iterator<sv> it = this.aKQ.iterator();
        while (it.hasNext()) {
            it.next().a(writableByteChannel);
        }
        ByteBuffer allocate = ByteBuffer.allocate(8);
        so.b(allocate, this.aET.limit() + 8);
        allocate.put(TYPE.getBytes());
        allocate.rewind();
        writableByteChannel.write(allocate);
        allocate.rewind();
        this.aET.rewind();
        writableByteChannel.write(this.aET);
        this.aET.rewind();
    }

    @Override // def.sv
    public tb BV() {
        return this.aKR;
    }

    @Override // def.sv
    public void a(tb tbVar) {
        this.aKR = tbVar;
    }

    @Override // def.sv
    public long getSize() {
        Iterator<sv> it = this.aKQ.iterator();
        long j = 8;
        while (it.hasNext()) {
            j += it.next().getSize();
        }
        return j + this.aET.limit();
    }

    @Override // def.sv
    public void a(aap aapVar, ByteBuffer byteBuffer, long j, si siVar) throws IOException {
        this.offset = aapVar.position() - byteBuffer.remaining();
        if (j > PlaybackStateCompat.ACTION_SET_CAPTIONING_ENABLED) {
            this.aET = aapVar.l(aapVar.position(), j);
            aapVar.aO(aapVar.position() + j);
        } else {
            this.aET = ByteBuffer.allocate(agv.bA(j));
            aapVar.read(this.aET);
        }
    }

    public void a(sv svVar) {
        this.aET.position(agv.bA(svVar.getSize()));
        this.aET = this.aET.slice();
        this.aKQ.add(svVar);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        tl tlVar = (tl) obj;
        return getData() == null ? tlVar.getData() == null : getData().equals(tlVar.getData());
    }

    public int hashCode() {
        if (this.aET != null) {
            return this.aET.hashCode();
        }
        return 0;
    }
}
