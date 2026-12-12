package kotlin.collections;

import def.cay;
import def.cka;
import java.util.Iterator;

/* compiled from: Iterators.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0010\n\u0002\u0018\u0002\n\u0002\u0010(\n\u0002\u0010\f\n\u0002\b\u0005\b&\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u0002H\u0086\u0002¢\u0006\u0002\u0010\u0005J\b\u0010\u0006\u001a\u00020\u0002H&¨\u0006\u0007"}, aMD = {"Lkotlin/collections/CharIterator;", "", "", "()V", "next", "()Ljava/lang/Character;", "nextChar", "kotlin-runtime"}, k = 1)
/* loaded from: classes2.dex */
public abstract class s implements cay, Iterator<Character> {
    public abstract char aNk();

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException("Operation is not supported for read-only collection");
    }

    @Override // java.util.Iterator
    @cka
    /* renamed from: aNj, reason: merged with bridge method [inline-methods] */
    public final Character next() {
        return Character.valueOf(aNk());
    }
}
