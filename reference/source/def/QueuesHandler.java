/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ans
 * 原始类名 : QueuesHandler
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ans.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.util.SparseArray;
import def.BaseDownloadTask;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import java.util.List;

/* compiled from: QueuesHandler.java */
/* loaded from: classes3.dex */
class QueuesHandler implements IQueuesHandler {
    static final int bwM = 1;
    static final int bwN = 2;
    static final int bwO = 3;
    private final SparseArray<Handler> bwL = new SparseArray<>();

    ans() {
    }

    @Override // def.anm
    public boolean h(amx amxVar) {
        int hashCode = amxVar.hashCode();
        List<amm.b> a2 = amw.SA().a(hashCode, amxVar);
        if (a(hashCode, a2, amxVar, false)) {
            return false;
        }
        Iterator<amm.b> it = a2.iterator();
        while (it.hasNext()) {
            it.next().Sg();
        }
        return true;
    }

    @Override // def.anm
    public boolean i(amx amxVar) {
        b bVar = new ArchTaskExecutor();
        int hashCode = bVar.hashCode();
        List<amm.b> a2 = amw.SA().a(hashCode, amxVar);
        if (a(hashCode, a2, amxVar, true)) {
            return false;
        }
        HandlerThread handlerThread = new HandlerThread(apf.h("filedownloader serial thread %s-%d", amxVar, Integer.valueOf(hashCode)));
        handlerThread.start();
        Handler handler = new Handler(handlerThread.getLooper(), bVar);
        bVar.setHandler(handler);
        bVar.aa(a2);
        bVar.ik(0);
        synchronized (this.bwL) {
            this.bwL.put(hashCode, handler);
        }
        return true;
    }

    @Override // def.anm
    public void Tq() {
        for (int i = 0; i < this.bwL.size(); i++) {
            a(this.bwL.get(this.bwL.keyAt(i)));
        }
    }

    @Override // def.anm
    public void Z(List<Integer> list) {
        Iterator<Integer> it = list.iterator();
        while (it.hasNext()) {
            b(this.bwL.get(it.next().intValue()));
        }
    }

    @Override // def.anm
    public int Tr() {
        return this.bwL.size();
    }

    @Override // def.anm
    public boolean ii(int i) {
        return this.bwL.get(i) != null;
    }

    private boolean a(int i, List<amm.b> list, amx amxVar, boolean z) {
        if (ana.isValid()) {
            ana.SM().a(list.size(), true, amxVar);
        }
        if (apc.bBo) {
            apc.e(anh.class, "start list attachKey[%d] size[%d] listener[%s] isSerial[%B]", Integer.valueOf(i), Integer.valueOf(list.size()), amxVar, Boolean.valueOf(z));
        }
        if (list != null && !list.isEmpty()) {
            return false;
        }
        apc.d(anh.class, "Tasks with the listener can't start, because can't find any task with the provided listener, maybe tasks instance has been started in the past, so they are all are inUsing, if in this case, you can use [BaseDownloadTask#reuse] to reuse theme first then start again: [%s, %B]", amxVar, Boolean.valueOf(z));
        return true;
    }

    /* compiled from: QueuesHandler.java */
    private class ArchTaskExecutor implements Handler.Callback {
        private int bwR = 0;
        private a bwS = new R(new WeakReference(this));
        private Handler mHandler;
        private List<amm.b> mList;

        b() {
        }

        public void setHandler(Handler handler) {
            this.mHandler = handler;
        }

        public void aa(List<amm.b> list) {
            this.mList = list;
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (message.what == 1) {
                if (message.arg1 >= this.mList.size()) {
                    synchronized (ans.this.bwL) {
                        ans.this.bwL.remove(this.mList.get(0).Sc());
                    }
                    amx amxVar = null;
                    if (this.mHandler != null && this.mHandler.getLooper() != null) {
                        this.mHandler.getLooper().quit();
                        this.mHandler = null;
                        this.mList = null;
                        this.bwS = null;
                    }
                    if (apc.bBo) {
                        Object[] objArr = new Object[2];
                        if (this.mList != null && this.mList.get(0) != null) {
                            amxVar = this.mList.get(0).RZ().RF();
                        }
                        objArr[0] = amxVar;
                        objArr[1] = Integer.valueOf(message.arg1);
                        apc.c(b.class, "final serial %s %d", objArr);
                    }
                    return true;
                }
                this.bwR = message.arg1;
                amm.b bVar = this.mList.get(this.bwR);
                synchronized (bVar.Si()) {
                    if (bVar.RZ().RN() == 0 && !amw.SA().a(bVar)) {
                        bVar.RZ().b(this.bwS.ij(this.bwR + 1));
                        bVar.Sg();
                    }
                    if (apc.bBo) {
                        apc.c(b.class, "direct go next by not contains %s %d", bVar, Integer.valueOf(message.arg1));
                    }
                    ik(message.arg1 + 1);
                    return true;
                }
            }
            if (message.what == 2) {
                Tx();
            } else if (message.what == 3) {
                Ty();
            }
            return true;
        }

        public void Tx() {
            this.mList.get(this.bwR).RZ().c(this.bwS);
            this.mHandler.removeCallbacksAndMessages(null);
        }

        public void Ty() {
            ik(this.bwR);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void ik(int i) {
            if (this.mHandler == null || this.mList == null) {
                apc.d(this, "need go next %d, but params is not ready %s %s", Integer.valueOf(i), this.mHandler, this.mList);
                return;
            }
            Message obtainMessage = this.mHandler.obtainMessage();
            obtainMessage.what = 1;
            obtainMessage.arg1 = i;
            if (apc.bBo) {
                Object[] objArr = new Object[2];
                amx amxVar = null;
                if (this.mList != null && this.mList.get(0) != null) {
                    amxVar = this.mList.get(0).RZ().RF();
                }
                objArr[0] = amxVar;
                objArr[1] = Integer.valueOf(obtainMessage.arg1);
                apc.c(b.class, "start next %s %s", objArr);
            }
            this.mHandler.sendMessage(obtainMessage);
        }
    }

    /* compiled from: QueuesHandler.java */
    private static class R implements BaseDownloadTask.a {
        private final WeakReference<b> bwP;
        private int bwQ;

        private a(WeakReference<b> weakReference) {
            this.bwP = weakReference;
        }

        public amm.a ij(int i) {
            this.bwQ = i;
            return this;
        }

        @Override // def.amm.a
        public void a(amm ammVar) {
            if (this.bwP == null || this.bwP.get() == null) {
                return;
            }
            this.bwP.get().ik(this.bwQ);
        }
    }

    private void a(Handler handler) {
        handler.sendEmptyMessage(2);
    }

    private void b(Handler handler) {
        handler.sendEmptyMessage(3);
    }
}
