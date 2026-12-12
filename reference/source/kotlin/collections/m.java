package kotlin.collections;

import def.bzs;
import def.cka;
import def.ckb;
import java.lang.reflect.Array;
import java.nio.charset.Charset;
import java.util.Collection;

/* compiled from: ArraysJVM.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000*\n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u001e\n\u0002\b\u0002\u001a/\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u00022\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u0002H\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u0005H\u0000¢\u0006\u0002\u0010\u0006\u001a,\u0010\u0007\u001a\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u0001\"\u0006\b\u0000\u0010\u0002\u0018\u0001*\f\u0012\u0006\b\u0001\u0012\u0002H\u0002\u0018\u00010\u0001H\u0086\b¢\u0006\u0002\u0010\b\u001a\u0015\u0010\t\u001a\u00020\n*\u00020\u000b2\u0006\u0010\f\u001a\u00020\rH\u0087\b\u001a&\u0010\u000e\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0006\b\u0000\u0010\u0002\u0018\u0001*\b\u0012\u0004\u0012\u0002H\u00020\u000fH\u0087\b¢\u0006\u0002\u0010\u0010¨\u0006\u0011"}, aMD = {"arrayOfNulls", "", "T", "reference", "size", "", "([Ljava/lang/Object;I)[Ljava/lang/Object;", "orEmpty", "([Ljava/lang/Object;)[Ljava/lang/Object;", "toString", "", "", "charset", "Ljava/nio/charset/Charset;", "toTypedArray", "", "(Ljava/util/Collection;)[Ljava/lang/Object;", "kotlin-stdlib"}, aME = "kotlin/collections/ArraysKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class m {
    @kotlin.internal.f
    private static final String a(@cka byte[] bArr, Charset charset) {
        return new String(bArr, charset);
    }

    private static final <T> T[] o(@cka Collection<? extends T> collection) {
        if (collection == null) {
            throw new kotlin.an("null cannot be cast to non-null type java.util.Collection<T>");
        }
        bzs.C(0, "T?");
        T[] tArr = (T[]) collection.toArray(new Object[0]);
        if (tArr != null) {
            return tArr;
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.Array<T>");
    }

    @cka
    public static final <T> T[] e(@cka T[] tArr, int i) {
        bzs.j(tArr, "reference");
        Object newInstance = Array.newInstance(tArr.getClass().getComponentType(), i);
        if (newInstance != null) {
            return (T[]) ((Object[]) newInstance);
        }
        throw new kotlin.an("null cannot be cast to non-null type kotlin.Array<T>");
    }

    private static final <T> T[] h(@ckb T[] tArr) {
        if (tArr != null) {
            return tArr;
        }
        bzs.C(0, "T?");
        return (T[]) new Object[0];
    }
}
