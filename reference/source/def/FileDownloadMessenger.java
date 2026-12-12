/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amz
 * 原始类名 : FileDownloadMessenger
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.liulishuo.filedownloader.message.BlockCompleteMessage;
import com.liulishuo.filedownloader.message.MessageSnapshot;
import def.BaseDownloadTask;
import def.ITaskHunter;
import java.util.Queue;
import java.util.concurrent.LinkedBlockingQueue;

/* compiled from: FileDownloadMessenger.java */
/* loaded from: classes3.dex */
class FileDownloadMessenger implements IFileDownloadMessenger {
    private amm.b bvW;
    private amm.d bvX;
    private Queue<MessageSnapshot> bvY;
    private boolean bvZ = false;

    amz(amm.b bVar, amm.d dVar) {
        a(bVar, dVar);
    }

    private void a(amm.b bVar, amm.d dVar) {
        this.bvW = bVar;
        this.bvX = dVar;
        this.bvY = new LinkedBlockingQueue();
    }

    @Override // def.anj
    public boolean SG() {
        if (apc.bBo) {
            apc.c(this, "notify begin %s", this.bvW);
        }
        if (this.bvW == null) {
            apc.d(this, "can't begin the task, the holder fo the messenger is nil, %d", Integer.valueOf(this.bvY.size()));
            return false;
        }
        this.bvX.onBegin();
        return true;
    }

    @Override // def.anj
    public void f(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            apc.c(this, "notify pending %s", this.bvW);
        }
        this.bvX.Sl();
        p(messageSnapshot);
    }

    @Override // def.anj
    public void g(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            apc.c(this, "notify started %s", this.bvW);
        }
        this.bvX.Sl();
        p(messageSnapshot);
    }

    @Override // def.anj
    public void h(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            apc.c(this, "notify connected %s", this.bvW);
        }
        this.bvX.Sl();
        p(messageSnapshot);
    }

    @Override // def.anj
    public void i(MessageSnapshot messageSnapshot) {
        amm RZ = this.bvW.RZ();
        if (apc.bBo) {
            apc.c(this, "notify progress %s %d %d", RZ, Long.valueOf(RZ.RI()), Long.valueOf(RZ.RL()));
        }
        if (RZ.RB() <= 0) {
            if (apc.bBo) {
                apc.c(this, "notify progress but client not request notify %s", this.bvW);
            }
        } else {
            this.bvX.Sl();
            p(messageSnapshot);
        }
    }

    @Override // def.anj
    public void j(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            apc.c(this, "notify block completed %s %s", this.bvW, Thread.currentThread().getName());
        }
        this.bvX.Sl();
        p(messageSnapshot);
    }

    @Override // def.anj
    public void k(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            amm RZ = this.bvW.RZ();
            apc.c(this, "notify retry %s %d %d %s", this.bvW, Integer.valueOf(RZ.RU()), Integer.valueOf(RZ.RV()), RZ.RQ());
        }
        this.bvX.Sl();
        p(messageSnapshot);
    }

    @Override // def.anj
    public void l(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            apc.c(this, "notify warn %s", this.bvW);
        }
        this.bvX.Sm();
        p(messageSnapshot);
    }

    @Override // def.anj
    public void m(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            apc.c(this, "notify error %s %s", this.bvW, this.bvW.RZ().RQ());
        }
        this.bvX.Sm();
        p(messageSnapshot);
    }

    @Override // def.anj
    public void n(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            apc.c(this, "notify paused %s", this.bvW);
        }
        this.bvX.Sm();
        p(messageSnapshot);
    }

    @Override // def.anj
    public void o(MessageSnapshot messageSnapshot) {
        if (apc.bBo) {
            apc.c(this, "notify completed %s", this.bvW);
        }
        this.bvX.Sm();
        p(messageSnapshot);
    }

    private void p(MessageSnapshot messageSnapshot) {
        if (this.bvW == null) {
            if (apc.bBo) {
                apc.c(this, "occur this case, it would be the host task of this messenger has been over(paused/warn/completed/error) on the other thread before receiving the snapshot(id[%d], status[%d])", Integer.valueOf(messageSnapshot.getId()), Byte.valueOf(messageSnapshot.RN()));
            }
        } else {
            if (this.bvZ || this.bvW.RZ().RF() == null) {
                if ((ana.isValid() || this.bvW.Sj()) && messageSnapshot.RN() == 4) {
                    this.bvX.Sm();
                }
                hV(messageSnapshot.RN());
                return;
            }
            this.bvY.offer(messageSnapshot);
            amy.SD().a(this);
        }
    }

    private void hV(int i) {
        if (com.liulishuo.filedownloader.model.b.iG(i)) {
            if (!this.bvY.isEmpty()) {
                MessageSnapshot peek = this.bvY.peek();
                apc.d(this, "the messenger[%s](with id[%d]) has already accomplished all his job, but there still are some messages in parcel queue[%d] queue-top-status[%d]", this, Integer.valueOf(peek.getId()), Integer.valueOf(this.bvY.size()), Byte.valueOf(peek.RN()));
            }
            this.bvW = null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // def.anj
    public void SH() {
        if (this.bvZ) {
            return;
        }
        MessageSnapshot poll = this.bvY.poll();
        byte RN = poll.RN();
        amm.b bVar = this.bvW;
        if (bVar == null) {
            throw new IllegalArgumentException(apf.h("can't handover the message, no master to receive this message(status[%d]) size[%d]", Integer.valueOf(RN), Integer.valueOf(this.bvY.size())));
        }
        amm RZ = bVar.RZ();
        amx RF = RZ.RF();
        ann.a Sa = bVar.Sa();
        hV(RN);
        if (RF == null || RF.isInvalid()) {
            return;
        }
        if (RN == 4) {
            try {
                RF.c(RZ);
                o(((BlockCompleteMessage) poll).Uy());
                return;
            } catch (Throwable th) {
                m(Sa.n(th));
                return;
            }
        }
        amt amtVar = RF instanceof FileDownloadLargeFileListener ? (amt) RF : null;
        switch (RN) {
            case -4:
                RF.e(RZ);
                return;
            case -3:
                RF.d(RZ);
                return;
            case -2:
                if (amtVar != null) {
                    amtVar.c(RZ, poll.Uz(), poll.UA());
                    return;
                } else {
                    RF.c(RZ, poll.UB(), poll.UC());
                    return;
                }
            case -1:
                RF.a(RZ, poll.getThrowable());
                return;
            case 0:
            case 4:
            default:
                return;
            case 1:
                if (amtVar != null) {
                    amtVar.a(RZ, poll.Uz(), poll.UA());
                    return;
                } else {
                    RF.a(RZ, poll.UB(), poll.UC());
                    return;
                }
            case 2:
                if (amtVar != null) {
                    amtVar.a(RZ, poll.getEtag(), poll.RT(), RZ.RI(), poll.UA());
                    return;
                } else {
                    RF.a(RZ, poll.getEtag(), poll.RT(), RZ.RH(), poll.UC());
                    return;
                }
            case 3:
                if (amtVar != null) {
                    amtVar.b(RZ, poll.Uz(), RZ.RL());
                    return;
                } else {
                    RF.b(RZ, poll.UB(), RZ.RK());
                    return;
                }
            case 5:
                if (amtVar != null) {
                    amtVar.a(RZ, poll.getThrowable(), poll.RV(), poll.Uz());
                    return;
                } else {
                    RF.a(RZ, poll.getThrowable(), poll.RV(), poll.UB());
                    return;
                }
            case 6:
                RF.b(RZ);
                return;
        }
    }

    @Override // def.anj
    public boolean SI() {
        return this.bvW.RZ().RW();
    }

    @Override // def.anj
    public void b(amm.b bVar, amm.d dVar) {
        if (this.bvW != null) {
            throw new IllegalStateException(apf.h("the messenger is working, can't re-appointment for %s", bVar));
        }
        a(bVar, dVar);
    }

    @Override // def.anj
    public boolean SJ() {
        return this.bvY.peek().RN() == 4;
    }

    @Override // def.anj
    public void SK() {
        this.bvZ = true;
    }

    public String toString() {
        Object[] objArr = new Object[2];
        objArr[0] = Integer.valueOf(this.bvW == null ? -1 : this.bvW.RZ().getId());
        objArr[1] = super.toString();
        return apf.h("%d:%s", objArr);
    }
}
