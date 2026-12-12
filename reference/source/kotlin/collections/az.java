package kotlin.collections;

import def.bzs;
import def.cka;
import java.util.List;

/* compiled from: ReversedViews.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0006\b\u0012\u0018\u0000*\u0006\b\u0000\u0010\u0001 \u00012\b\u0012\u0004\u0012\u0002H\u00010\u0002B\u0013\u0012\f\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004¢\u0006\u0002\u0010\u0005J\u0016\u0010\n\u001a\u00028\u00002\u0006\u0010\u000b\u001a\u00020\u0007H\u0096\u0002¢\u0006\u0002\u0010\fR\u0014\u0010\u0003\u001a\b\u0012\u0004\u0012\u00028\u00000\u0004X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\u0006\u001a\u00020\u00078VX\u0096\u0004¢\u0006\u0006\u001a\u0004\b\b\u0010\t¨\u0006\r"}, aMD = {"Lkotlin/collections/ReversedListReadOnly;", "T", "Lkotlin/collections/AbstractList;", "delegate", "", "(Ljava/util/List;)V", "size", "", "getSize", "()I", "get", "index", "(I)Ljava/lang/Object;", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
class az<T> extends d<T> {
    private final List<T> dNP;

    /* JADX WARN: Multi-variable type inference failed */
    public az(@cka List<? extends T> list) {
        bzs.j(list, "delegate");
        this.dNP = list;
    }

    @Override // kotlin.collections.d, kotlin.collections.a
    public int getSize() {
        return this.dNP.size();
    }

    @Override // kotlin.collections.d, java.util.List
    public T get(int i) {
        int t;
        List<T> list = this.dNP;
        t = y.t(this, i);
        return list.get(t);
    }
}
