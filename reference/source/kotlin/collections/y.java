package kotlin.collections;

import def.bwz;
import def.bzs;
import def.cbx;
import def.cka;
import java.util.List;

/* compiled from: ReversedViews.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0018\n\u0000\n\u0002\u0010 \n\u0000\n\u0002\u0010!\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0005\u001a\u001c\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0001\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0001\u001a#\u0010\u0000\u001a\b\u0012\u0004\u0012\u0002H\u00020\u0003\"\u0004\b\u0000\u0010\u0002*\b\u0012\u0004\u0012\u0002H\u00020\u0003H\u0007¢\u0006\u0002\b\u0004\u001a\u001d\u0010\u0005\u001a\u00020\u0006*\u0006\u0012\u0002\b\u00030\u00012\u0006\u0010\u0007\u001a\u00020\u0006H\u0002¢\u0006\u0002\b\b\u001a\u001d\u0010\t\u001a\u00020\u0006*\u0006\u0012\u0002\b\u00030\u00012\u0006\u0010\u0007\u001a\u00020\u0006H\u0002¢\u0006\u0002\b\n¨\u0006\u000b"}, aMD = {"asReversed", "", "T", "", "asReversedMutable", "reverseElementIndex", "", "index", "reverseElementIndex$CollectionsKt__ReversedViewsKt", "reversePositionIndex", "reversePositionIndex$CollectionsKt__ReversedViewsKt", "kotlin-stdlib"}, aME = "kotlin/collections/CollectionsKt", aMG = 1, k = 5)
/* loaded from: classes2.dex */
class y extends x {
    /* JADX INFO: Access modifiers changed from: private */
    public static final int t(@cka List<?> list, int i) {
        int bO = t.bO(list);
        if (i >= 0 && bO >= i) {
            return t.bO(list) - i;
        }
        throw new IndexOutOfBoundsException("Element index " + i + " must be in range [" + new cbx(0, t.bO(list)) + "].");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int u(@cka List<?> list, int i) {
        int size = list.size();
        if (i >= 0 && size >= i) {
            return list.size() - i;
        }
        throw new IndexOutOfBoundsException("Position index " + i + " must be in range [" + new cbx(0, list.size()) + "].");
    }

    @cka
    public static final <T> List<T> bR(@cka List<? extends T> list) {
        bzs.j(list, "$receiver");
        return new az(list);
    }

    @bwz(name = "asReversedMutable")
    @cka
    public static final <T> List<T> bS(@cka List<T> list) {
        bzs.j(list, "$receiver");
        return new ay(list);
    }
}
