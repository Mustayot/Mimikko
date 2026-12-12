package com.liulishuo.filedownloader.message;

/* compiled from: MessageSnapshotFlow.java */
/* loaded from: classes.dex */
public class c {
    private volatile e bzI;
    private volatile b bzJ;

    /* compiled from: MessageSnapshotFlow.java */
    public interface b {
        void r(MessageSnapshot messageSnapshot);
    }

    /* compiled from: MessageSnapshotFlow.java */
    public static final class a {
        private static final c bzK = new c();
    }

    public static c UF() {
        return a.bzK;
    }

    public void a(b bVar) {
        this.bzJ = bVar;
        if (bVar == null) {
            this.bzI = null;
        } else {
            this.bzI = new e(5, bVar);
        }
    }

    public void s(MessageSnapshot messageSnapshot) {
        if (messageSnapshot instanceof com.liulishuo.filedownloader.message.a) {
            if (this.bzJ != null) {
                this.bzJ.r(messageSnapshot);
            }
        } else if (this.bzI != null) {
            this.bzI.u(messageSnapshot);
        }
    }
}
