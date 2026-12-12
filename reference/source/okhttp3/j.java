package okhttp3;

import java.net.Socket;
import javax.annotation.Nullable;

/* compiled from: Connection.java */
/* loaded from: classes.dex */
public interface j {
    @Nullable
    t handshake();

    Protocol protocol();

    af route();

    Socket socket();
}
