package com.bumptech.glide.load;

import android.support.annotation.Nullable;
import java.io.IOException;

/* compiled from: HttpException.java */
/* loaded from: classes.dex */
public final class b extends IOException {
    public static final int UNKNOWN = -1;
    private static final long serialVersionUID = 1;
    private final int statusCode;

    public b(int i) {
        this("Http request failed with status code: " + i, i);
    }

    public b(String str) {
        this(str, -1);
    }

    public b(String str, int i) {
        this(str, i, null);
    }

    public b(String str, int i, @Nullable Throwable th) {
        super(str, th);
        this.statusCode = i;
    }

    public int getStatusCode() {
        return this.statusCode;
    }
}
