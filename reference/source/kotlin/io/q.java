package kotlin.io;

import def.bzs;
import def.cay;
import def.ccq;
import def.cka;
import java.io.BufferedReader;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* compiled from: ReadWrite.kt */
@kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010(\n\u0000\b\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\r\u0012\u0006\u0010\u0003\u001a\u00020\u0004¢\u0006\u0002\u0010\u0005J\u000f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00020\u0007H\u0096\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\b"}, aMD = {"Lkotlin/io/LinesSequence;", "Lkotlin/sequences/Sequence;", "", "reader", "Ljava/io/BufferedReader;", "(Ljava/io/BufferedReader;)V", "iterator", "", "kotlin-stdlib"}, k = 1)
/* loaded from: classes2.dex */
final class q implements ccq<String> {
    private final BufferedReader dPf;

    public q(@cka BufferedReader bufferedReader) {
        bzs.j(bufferedReader, "reader");
        this.dPf = bufferedReader;
    }

    /* compiled from: ReadWrite.kt */
    @kotlin.s(aMA = {1, 1, 10}, aMB = {1, 0, 2}, aMC = {"\u0000\u0019\n\u0000\n\u0002\u0010(\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\b\u0004*\u0001\u0000\b\n\u0018\u00002\b\u0012\u0004\u0012\u00020\u00020\u0001B\u0005¢\u0006\u0002\u0010\u0003J\t\u0010\u0007\u001a\u00020\u0005H\u0096\u0002J\t\u0010\b\u001a\u00020\u0002H\u0096\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0002X\u0082\u000e¢\u0006\u0002\n\u0000¨\u0006\t"}, aMD = {"kotlin/io/LinesSequence$iterator$1", "", "", "(Lkotlin/io/LinesSequence;)V", "done", "", "nextValue", "hasNext", "next", "kotlin-stdlib"}, k = 1)
    public static final class a implements cay, Iterator<String> {
        private String dPg;
        private boolean done;

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException("Operation is not supported for read-only collection");
        }

        a() {
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            if (this.dPg == null && !this.done) {
                this.dPg = q.this.dPf.readLine();
                if (this.dPg == null) {
                    this.done = true;
                }
            }
            return this.dPg != null;
        }

        @Override // java.util.Iterator
        @cka
        public String next() {
            if (!hasNext()) {
                throw new NoSuchElementException();
            }
            String str = this.dPg;
            this.dPg = (String) null;
            if (str == null) {
                bzs.aPe();
            }
            return str;
        }
    }

    @Override // def.ccq
    @cka
    public Iterator<String> iterator() {
        return new a();
    }
}
