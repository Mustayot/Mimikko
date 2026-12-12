package androidx.versionedparcelable;

import android.os.Parcelable;
import android.support.annotation.RestrictTo;
import java.io.InputStream;
import java.io.OutputStream;

/* compiled from: ParcelUtils.java */
@RestrictTo({RestrictTo.Scope.LIBRARY_GROUP})
/* loaded from: classes.dex */
public class c {
    private c() {
    }

    public static Parcelable a(h hVar) {
        return new ParcelImpl(hVar);
    }

    public static <T extends h> T b(Parcelable parcelable) {
        if (!(parcelable instanceof ParcelImpl)) {
            throw new IllegalArgumentException("Invalid parcel");
        }
        return (T) ((ParcelImpl) parcelable).al();
    }

    public static void a(h hVar, OutputStream outputStream) {
        g gVar = new g(null, outputStream);
        gVar.b(hVar);
        gVar.an();
    }

    public static <T extends h> T c(InputStream inputStream) {
        return (T) new g(inputStream, null).ax();
    }
}
