package retrofit2.converter.gson;

import com.google.gson.e;
import com.google.gson.stream.c;
import com.google.gson.v;
import def.cdf;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.nio.charset.Charset;
import okhttp3.ac;
import okhttp3.x;
import retrofit2.Converter;

/* loaded from: classes2.dex */
final class GsonRequestBodyConverter<T> implements Converter<T, ac> {
    private static final x MEDIA_TYPE = x.oN("application/json; charset=UTF-8");
    private static final Charset UTF_8 = Charset.forName("UTF-8");
    private final v<T> adapter;
    private final e gson;

    /* JADX WARN: Multi-variable type inference failed */
    @Override // retrofit2.Converter
    public /* bridge */ /* synthetic */ ac convert(Object obj) throws IOException {
        return convert((GsonRequestBodyConverter<T>) obj);
    }

    GsonRequestBodyConverter(e eVar, v<T> vVar) {
        this.gson = eVar;
        this.adapter = vVar;
    }

    @Override // retrofit2.Converter
    public ac convert(T t) throws IOException {
        cdf cdfVar = new cdf();
        c a = this.gson.a(new OutputStreamWriter(cdfVar.aTX(), UTF_8));
        this.adapter.a(a, (c) t);
        a.close();
        return ac.create(MEDIA_TYPE, cdfVar.readByteString());
    }
}
