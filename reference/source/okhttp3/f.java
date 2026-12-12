package okhttp3;

import java.io.IOException;

/* compiled from: Callback.java */
/* loaded from: classes2.dex */
public interface f {
    void onFailure(e eVar, IOException iOException);

    void onResponse(e eVar, ad adVar) throws IOException;
}
