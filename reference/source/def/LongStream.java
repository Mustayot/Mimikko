/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ht
 * 原始类名 : LongStream
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ht.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.LongPredicate;
import def.PrimitiveIterator;
import java.io.Closeable;
import java.util.Comparator;
import java.util.NoSuchElementException;

/* compiled from: LongStream.java */
/* loaded from: classes3.dex */
public final class LongStream implements Closeable {
    private static final ht aqw = new LongStream(new PrimitiveIterator.c() { // from class: def.ht.1
        @Override // java.util.Iterator
        public boolean hasNext() {
            return false;
        }

        @Override // def.kx.c
        public long nextLong() {
            return 0L;
        }
    });
    private static final kl<Long> aqy = new ToLongFunction<Long>() { // from class: def.ht.5
        @Override // def.kl
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public long applyAsLong(Long l) {
            return l.longValue();
        }
    };
    private final kq aqo;
    private final kx.c aqx;

    public static ht uA() {
        return aqw;
    }

    public static ht a(kx.c cVar) {
        hu.requireNonNull(cVar);
        return new LongStream(cVar);
    }

    public static ht c(long... jArr) {
        hu.requireNonNull(jArr);
        if (jArr.length == 0) {
            return uA();
        }
        return new LongStream(new com.annimon.stream.operator.aq(jArr));
    }

    public static ht I(long j) {
        return new LongStream(new com.annimon.stream.operator.aq(new long[]{j}));
    }

    public static ht e(long j, long j2) {
        if (j >= j2) {
            return uA();
        }
        return f(j, j2 - 1);
    }

    public static ht f(long j, long j2) {
        if (j > j2) {
            return uA();
        }
        if (j == j2) {
            return I(j);
        }
        return new LongStream(new com.annimon.stream.operator.bd(j, j2));
    }

    public static ht a(jk jkVar) {
        hu.requireNonNull(jkVar);
        return new LongStream(new com.annimon.stream.operator.av(jkVar));
    }

    public static ht a(long j, jn jnVar) {
        hu.requireNonNull(jnVar);
        return new LongStream(new com.annimon.stream.operator.aw(j, jnVar));
    }

    public static ht a(long j, jj jjVar, jn jnVar) {
        hu.requireNonNull(jjVar);
        return a(j, jnVar).c(jjVar);
    }

    public static ht a(ht htVar, ht htVar2) {
        hu.requireNonNull(htVar);
        hu.requireNonNull(htVar2);
        return new LongStream(new com.annimon.stream.operator.ar(htVar.aqx, htVar2.aqx)).l(ko.a(htVar, htVar2));
    }

    private ht(kx.c cVar) {
        this(null, cVar);
    }

    ht(kq kqVar, kx.c cVar) {
        this.aqo = kqVar;
        this.aqx = cVar;
    }

    public kx.c uB() {
        return this.aqx;
    }

    public <R> R f(is<ht, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public ib<Long> ud() {
        return new Stream<>(this.aqo, this.aqx);
    }

    public ht a(jj jjVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.at(this.aqx, jjVar));
    }

    public ht b(jj jjVar) {
        return a(jj.a.k(jjVar));
    }

    public ht a(jn jnVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.ay(this.aqx, jnVar));
    }

    public <R> ib<R> a(ji<? extends R> jiVar) {
        return new Stream<>(this.aqo, new com.annimon.stream.operator.bb(this.aqx, jiVar));
    }

    public hs a(jm jmVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.ba(this.aqx, jmVar));
    }

    public hp a(jl jlVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.az(this.aqx, jlVar));
    }

    public ht b(ji<? extends LongStream> jiVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.au(this.aqx, jiVar));
    }

    public ht uC() {
        return ud().vc().f(aqy);
    }

    public ht uD() {
        return new LongStream(this.aqo, new com.annimon.stream.operator.bi(this.aqx));
    }

    public ht h(Comparator<Long> comparator) {
        return ud().i(comparator).f(aqy);
    }

    public ht bR(int i) {
        if (i > 0) {
            return i == 1 ? this : new LongStream(this.aqo, new com.annimon.stream.operator.be(this.aqx, i));
        }
        throw new IllegalArgumentException("stepWidth cannot be zero or negative");
    }

    public ht a(jh jhVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.bc(this.aqx, jhVar));
    }

    public ht a(jg jgVar) {
        hu.requireNonNull(jgVar);
        return new LongStream(this.aqo, new com.annimon.stream.operator.bf(this.aqx, jgVar));
    }

    public ht a(long j, jg jgVar) {
        hu.requireNonNull(jgVar);
        return new LongStream(this.aqo, new com.annimon.stream.operator.bg(this.aqx, j, jgVar));
    }

    public ht c(jj jjVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.bk(this.aqx, jjVar));
    }

    public ht d(jj jjVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.bj(this.aqx, jjVar));
    }

    public ht e(jj jjVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.as(this.aqx, jjVar));
    }

    public ht J(long j) {
        if (j < 0) {
            throw new IllegalArgumentException("maxSize cannot be negative");
        }
        if (j == 0) {
            return uA();
        }
        return new LongStream(this.aqo, new com.annimon.stream.operator.ax(this.aqx, j));
    }

    public ht K(long j) {
        if (j >= 0) {
            return j == 0 ? this : new LongStream(this.aqo, new com.annimon.stream.operator.bh(this.aqx, j));
        }
        throw new IllegalArgumentException("n cannot be negative");
    }

    public void b(jh jhVar) {
        while (this.aqx.hasNext()) {
            jhVar.accept(this.aqx.nextLong());
        }
    }

    public long b(long j, jg jgVar) {
        while (this.aqx.hasNext()) {
            j = jgVar.applyAsLong(j, this.aqx.nextLong());
        }
        return j;
    }

    public hz b(jg jgVar) {
        boolean z = false;
        long j = 0;
        while (this.aqx.hasNext()) {
            long nextLong = this.aqx.nextLong();
            if (z) {
                j = jgVar.applyAsLong(j, nextLong);
            } else {
                z = true;
                j = nextLong;
            }
        }
        return z ? hz.L(j) : hz.uR();
    }

    public long[] toArray() {
        return kp.b(this.aqx);
    }

    public <R> R a(js<R> jsVar, jq<R> jqVar) {
        R r = jsVar.get();
        while (this.aqx.hasNext()) {
            jqVar.accept(r, this.aqx.nextLong());
        }
        return r;
    }

    public long sum() {
        long j = 0;
        while (this.aqx.hasNext()) {
            j += this.aqx.nextLong();
        }
        return j;
    }

    public hz uE() {
        return b(new LongBinaryOperator() { // from class: def.ht.2
            @Override // def.jg
            public long applyAsLong(long j, long j2) {
                return Math.min(j, j2);
            }
        });
    }

    public hz uF() {
        return b(new LongBinaryOperator() { // from class: def.ht.3
            @Override // def.jg
            public long applyAsLong(long j, long j2) {
                return Math.max(j, j2);
            }
        });
    }

    public long count() {
        long j = 0;
        while (this.aqx.hasNext()) {
            this.aqx.nextLong();
            j++;
        }
        return j;
    }

    public boolean f(jj jjVar) {
        while (this.aqx.hasNext()) {
            if (jjVar.test(this.aqx.nextLong())) {
                return true;
            }
        }
        return false;
    }

    public boolean g(jj jjVar) {
        while (this.aqx.hasNext()) {
            if (!jjVar.test(this.aqx.nextLong())) {
                return false;
            }
        }
        return true;
    }

    public boolean h(jj jjVar) {
        while (this.aqx.hasNext()) {
            if (jjVar.test(this.aqx.nextLong())) {
                return false;
            }
        }
        return true;
    }

    public hz uG() {
        if (this.aqx.hasNext()) {
            return hz.L(this.aqx.nextLong());
        }
        return hz.uR();
    }

    public hz uH() {
        return b(new LongBinaryOperator() { // from class: def.ht.4
            @Override // def.jg
            public long applyAsLong(long j, long j2) {
                return j2;
            }
        });
    }

    public long uI() {
        if (!this.aqx.hasNext()) {
            throw new NoSuchElementException("LongStream contains no element");
        }
        long nextLong = this.aqx.nextLong();
        if (this.aqx.hasNext()) {
            throw new IllegalStateException("LongStream contains more than one element");
        }
        return nextLong;
    }

    public hz uJ() {
        if (!this.aqx.hasNext()) {
            return hz.uR();
        }
        long nextLong = this.aqx.nextLong();
        if (this.aqx.hasNext()) {
            throw new IllegalStateException("LongStream contains more than one element");
        }
        return hz.L(nextLong);
    }

    public ht l(Runnable runnable) {
        kq kqVar;
        hu.requireNonNull(runnable);
        if (this.aqo == null) {
            kqVar = new Params();
            kqVar.ase = runnable;
        } else {
            kqVar = this.aqo;
            kqVar.ase = ko.a(kqVar.ase, runnable);
        }
        return new LongStream(kqVar, this.aqx);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.aqo == null || this.aqo.ase == null) {
            return;
        }
        this.aqo.ase.run();
        this.aqo.ase = null;
    }
}
