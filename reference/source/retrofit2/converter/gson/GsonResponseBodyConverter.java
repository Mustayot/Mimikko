package retrofit2.converter.gson;

import com.google.gson.e;
import com.google.gson.v;
import java.io.IOException;
import okhttp3.ae;
import retrofit2.Converter;

/* loaded from: classes2.dex */
final class GsonResponseBodyConverter<T> implements Converter<ae, T> {
    private final v<T> adapter;
    private final e gson;

    GsonResponseBodyConverter(e eVar, v<T> vVar) {
        this.gson = eVar;
        this.adapter = vVar;
    }

    @Override // retrofit2.Converter
    public T convert(ae aeVar) throws IOException {
        try {
            return this.adapter.b(this.gson.b(aeVar.charStream()));
        } finally {
            aeVar.close();
        }
    }
}
