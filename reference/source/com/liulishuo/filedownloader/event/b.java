package com.liulishuo.filedownloader.event;

/* compiled from: DownloadEventSampleListener.java */
/* loaded from: classes.dex */
public class b extends e {
    private final a bzk;

    /* compiled from: DownloadEventSampleListener.java */
    public interface a {
        boolean a(c cVar);
    }

    public b(a aVar) {
        this.bzk = aVar;
    }

    @Override // com.liulishuo.filedownloader.event.e
    public boolean a(c cVar) {
        return this.bzk != null && this.bzk.a(cVar);
    }
}
