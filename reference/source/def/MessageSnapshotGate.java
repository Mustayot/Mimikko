/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anq
 * 原始类名 : MessageSnapshotGate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.message.MessageSnapshot;
import com.liulishuo.filedownloader.message.c;
import def.BaseDownloadTask;
import java.util.List;

/* compiled from: MessageSnapshotGate.java */
/* loaded from: classes3.dex */
public class MessageSnapshotGate implements DefaultTaskExecutor.b {
    private boolean a(List<amm.b> list, MessageSnapshot messageSnapshot) {
        boolean a;
        if (list.size() > 1 && messageSnapshot.RN() == -3) {
            for (amm.b bVar : list) {
                synchronized (bVar.Si()) {
                    if (bVar.Sa().c(messageSnapshot)) {
                        apc.c(this, "updateMoreLikelyCompleted", new Object[0]);
                        return true;
                    }
                }
            }
        }
        for (amm.b bVar2 : list) {
            synchronized (bVar2.Si()) {
                if (bVar2.Sa().b(messageSnapshot)) {
                    apc.c(this, "updateKeepFlow", new Object[0]);
                    return true;
                }
            }
        }
        if (-4 == messageSnapshot.RN()) {
            for (amm.b bVar3 : list) {
                synchronized (bVar3.Si()) {
                    if (bVar3.Sa().d(messageSnapshot)) {
                        apc.c(this, "updateSampleFilePathTaskRunning", new Object[0]);
                        return true;
                    }
                }
            }
        }
        if (list.size() != 1) {
            return false;
        }
        amm.b bVar4 = list.get(0);
        synchronized (bVar4.Si()) {
            apc.c(this, "updateKeepAhead", new Object[0]);
            a = bVar4.Sa().a(messageSnapshot);
        }
        return a;
    }

    @Override // com.liulishuo.filedownloader.message.c.b
    public void r(MessageSnapshot messageSnapshot) {
        synchronized (Integer.toString(messageSnapshot.getId()).intern()) {
            List<amm.b> hT = amw.SA().hT(messageSnapshot.getId());
            if (hT.size() > 0) {
                amm RZ = hT.get(0).RZ();
                if (apc.bBo) {
                    apc.c(this, "~~~callback %s old[%s] new[%s] %d", Integer.valueOf(messageSnapshot.getId()), Byte.valueOf(RZ.RN()), Byte.valueOf(messageSnapshot.RN()), Integer.valueOf(hT.size()));
                }
                if (!a(hT, messageSnapshot)) {
                    StringBuilder sb = new StringBuilder("The event isn't consumed, id:" + messageSnapshot.getId() + " status:" + ((int) messageSnapshot.RN()) + " task-count:" + hT.size());
                    for (amm.b bVar : hT) {
                        sb.append(" | ");
                        sb.append((int) bVar.RZ().RN());
                    }
                    apc.b(this, sb.toString(), new Object[0]);
                }
            } else {
                apc.b(this, "Receive the event %d, but there isn't any running task in the upper layer", Byte.valueOf(messageSnapshot.RN()));
            }
        }
    }
}
