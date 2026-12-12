package kotlin.collections;

import def.bzs;
import def.cka;
import java.util.ArrayList;
import java.util.List;

/* compiled from: Arrays.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0018\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010\u0011\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a+\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\u0012\u0012\u000e\b\u0001\u0012\n\u0012\u0006\b\u0001\u0012\u0002H\u00020\u00030\u0003¢\u0006\u0002\u0010\u0004\u001aG\u0010\u0005\u001a\u001a\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00020\u0001\u0012\n\u0012\b\u0012\u0004\u0012\u0002H\u00070\u00010\u0006\"\u0004\b\u0000\u0010\u0002\"\u0004\b\u0001\u0010\u0007*\u0016\u0012\u0012\b\u0001\u0012\u000e\u0012\u0004\u0012\u0002H\u0002\u0012\u0004\u0012\u0002H\u00070\u00060\u0003¢\u0006\u0002\u0010\b¨\u0006\t"}, aMD = {"flatten", "", "T", "", "([[Ljava/lang/Object;)Ljava/util/List;", "unzip", "Lkotlin/Pair;", "R", "([Lkotlin/Pair;)Lkotlin/Pair;", "kotlin-stdlib"}, aME = "kotlin/collections/ArraysKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class n extends m {
    @cka
    public static final <T> List<T> a(@cka T[][] tArr) {
        bzs.j(tArr, "$receiver");
        int i = 0;
        for (T[] tArr2 : tArr) {
            i += tArr2.length;
        }
        ArrayList arrayList = new ArrayList(i);
        for (T[] tArr3 : tArr) {
            t.addAll(arrayList, tArr3);
        }
        return arrayList;
    }

    @cka
    public static final <T, R> kotlin.v<List<T>, List<R>> a(@cka kotlin.v<? extends T, ? extends R>[] vVarArr) {
        bzs.j(vVarArr, "$receiver");
        ArrayList arrayList = new ArrayList(vVarArr.length);
        ArrayList arrayList2 = new ArrayList(vVarArr.length);
        for (kotlin.v<? extends T, ? extends R> vVar : vVarArr) {
            arrayList.add(vVar.getFirst());
            arrayList2.add(vVar.getSecond());
        }
        return kotlin.al.m(arrayList, arrayList2);
    }
}
