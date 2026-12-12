package okhttp3;

import java.io.IOException;

/* compiled from: Call.java */
/* loaded from: classes2.dex */
public interface e extends Cloneable {

    /* compiled from: Call.java */
    /* loaded from: classes.dex */
    public interface a {
        e a(ab abVar);
    }

    void a(f fVar);

    ad aRN() throws IOException;

    e aRO();

    void cancel();

    boolean isCanceled();

    boolean isExecuted();

    ab request();
}
