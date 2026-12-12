package okhttp3.internal.cache;

import def.cea;
import java.io.IOException;

/* loaded from: classes2.dex */
public interface CacheRequest {
    void abort();

    cea body() throws IOException;
}
