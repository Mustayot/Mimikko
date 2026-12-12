package retrofit2;

import javax.annotation.Nullable;
import okhttp3.Protocol;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.ae;
import okhttp3.u;

/* loaded from: classes.dex */
public final class Response<T> {

    @Nullable
    private final T body;

    @Nullable
    private final ae errorBody;
    private final ad rawResponse;

    public static <T> Response<T> success(@Nullable T t) {
        return success(t, new ad.a().sp(200).oS("OK").a(Protocol.HTTP_1_1).b(new ab.a().oQ("http://localhost/").build()).aTS());
    }

    public static <T> Response<T> success(@Nullable T t, u uVar) {
        Utils.checkNotNull(uVar, "headers == null");
        return success(t, new ad.a().sp(200).oS("OK").a(Protocol.HTTP_1_1).d(uVar).b(new ab.a().oQ("http://localhost/").build()).aTS());
    }

    public static <T> Response<T> success(@Nullable T t, ad adVar) {
        Utils.checkNotNull(adVar, "rawResponse == null");
        if (!adVar.isSuccessful()) {
            throw new IllegalArgumentException("rawResponse must be successful response");
        }
        return new Response<>(adVar, t, null);
    }

    public static <T> Response<T> error(int i, ae aeVar) {
        if (i < 400) {
            throw new IllegalArgumentException("code < 400: " + i);
        }
        return error(aeVar, new ad.a().sp(i).oS("Response.error()").a(Protocol.HTTP_1_1).b(new ab.a().oQ("http://localhost/").build()).aTS());
    }

    public static <T> Response<T> error(ae aeVar, ad adVar) {
        Utils.checkNotNull(aeVar, "body == null");
        Utils.checkNotNull(adVar, "rawResponse == null");
        if (adVar.isSuccessful()) {
            throw new IllegalArgumentException("rawResponse should not be successful response");
        }
        return new Response<>(adVar, null, aeVar);
    }

    private Response(ad adVar, @Nullable T t, @Nullable ae aeVar) {
        this.rawResponse = adVar;
        this.body = t;
        this.errorBody = aeVar;
    }

    public ad raw() {
        return this.rawResponse;
    }

    public int code() {
        return this.rawResponse.code();
    }

    public String message() {
        return this.rawResponse.message();
    }

    public u headers() {
        return this.rawResponse.headers();
    }

    public boolean isSuccessful() {
        return this.rawResponse.isSuccessful();
    }

    @Nullable
    public T body() {
        return this.body;
    }

    @Nullable
    public ae errorBody() {
        return this.errorBody;
    }

    public String toString() {
        return this.rawResponse.toString();
    }
}
