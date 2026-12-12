package com.liulishuo.filedownloader.message;

import com.liulishuo.filedownloader.message.c;
import def.apa;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;

/* compiled from: MessageSnapshotThreadPool.java */
/* loaded from: classes.dex */
public class e {
    private final c.b bzJ;
    private final List<a> bzL = new ArrayList();

    e(int i, c.b bVar) {
        this.bzJ = bVar;
        for (int i2 = 0; i2 < i; i2++) {
            this.bzL.add(new a(i2));
        }
    }

    public void u(MessageSnapshot messageSnapshot) {
        a aVar = null;
        try {
            synchronized (this.bzL) {
                int id = messageSnapshot.getId();
                Iterator<a> it = this.bzL.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    a next = it.next();
                    if (next.bzM.contains(Integer.valueOf(id))) {
                        aVar = next;
                        break;
                    }
                }
                if (aVar == null) {
                    int i = 0;
                    Iterator<a> it2 = this.bzL.iterator();
                    while (true) {
                        if (!it2.hasNext()) {
                            break;
                        }
                        a next2 = it2.next();
                        if (next2.bzM.size() <= 0) {
                            aVar = next2;
                            break;
                        } else if (i == 0 || next2.bzM.size() < i) {
                            i = next2.bzM.size();
                            aVar = next2;
                        }
                    }
                }
                aVar.iC(id);
            }
        } finally {
            aVar.u(messageSnapshot);
        }
    }

    /* compiled from: MessageSnapshotThreadPool.java */
    public class a {
        private final List<Integer> bzM = new ArrayList();
        private final Executor mExecutor;

        public a(int i) {
            this.mExecutor = apa.p(1, "Flow-" + i);
        }

        public void iC(int i) {
            this.bzM.add(Integer.valueOf(i));
        }

        public void u(final MessageSnapshot messageSnapshot) {
            this.mExecutor.execute(new Runnable() { // from class: com.liulishuo.filedownloader.message.e.a.1
                @Override // java.lang.Runnable
                public void run() {
                    e.this.bzJ.r(messageSnapshot);
                    a.this.bzM.remove(Integer.valueOf(messageSnapshot.getId()));
                }
            });
        }
    }
}
