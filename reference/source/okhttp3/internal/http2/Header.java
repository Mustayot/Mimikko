package okhttp3.internal.http2;

import def.cdi;
import okhttp3.internal.Util;

/* loaded from: classes2.dex */
public final class Header {
    final int hpackSize;
    public final cdi name;
    public final cdi value;
    public static final cdi PSEUDO_PREFIX = cdi.encodeUtf8(":");
    public static final cdi RESPONSE_STATUS = cdi.encodeUtf8(":status");
    public static final cdi TARGET_METHOD = cdi.encodeUtf8(":method");
    public static final cdi TARGET_PATH = cdi.encodeUtf8(":path");
    public static final cdi TARGET_SCHEME = cdi.encodeUtf8(":scheme");
    public static final cdi TARGET_AUTHORITY = cdi.encodeUtf8(":authority");

    public Header(String str, String str2) {
        this(cdi.encodeUtf8(str), cdi.encodeUtf8(str2));
    }

    public Header(cdi cdiVar, String str) {
        this(cdiVar, cdi.encodeUtf8(str));
    }

    public Header(cdi cdiVar, cdi cdiVar2) {
        this.name = cdiVar;
        this.value = cdiVar2;
        this.hpackSize = cdiVar.size() + 32 + cdiVar2.size();
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof Header)) {
            return false;
        }
        Header header = (Header) obj;
        return this.name.equals(header.name) && this.value.equals(header.value);
    }

    public int hashCode() {
        return ((527 + this.name.hashCode()) * 31) + this.value.hashCode();
    }

    public String toString() {
        return Util.format("%s: %s", this.name.utf8(), this.value.utf8());
    }
}
