/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hp
 * 原始类名 : DoubleStream
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.DoublePredicate;
import def.PrimitiveIterator;
import java.io.Closeable;
import java.util.Comparator;
import java.util.NoSuchElementException;

/* compiled from: DoubleStream.java */
/* loaded from: classes3.dex */
public final class DoubleStream implements Closeable {
    private static final hp aqm = new DoubleStream(new PrimitiveIterator.a() { // from class: def.hp.1
        @Override // java.util.Iterator
        public boolean hasNext() {
            return false;
        }

        @Override // def.kx.a
        public double nextDouble() {
            return 0.0d;
        }
    });
    private static final kj<Double> aqp = new ToDoubleFunction<Double>() { // from class: def.hp.5
        @Override // def.kj
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public double applyAsDouble(Double d) {
            return d.doubleValue();
        }
    };
    private final kx.a aqn;
    private final kq aqo;

    public static hp ub() {
        return aqm;
    }

    public static hp a(kx.a aVar) {
        hu.requireNonNull(aVar);
        return new DoubleStream(aVar);
    }

    public static hp b(double... dArr) {
        hu.requireNonNull(dArr);
        if (dArr.length == 0) {
            return ub();
        }
        return new DoubleStream(new com.annimon.stream.operator.a(dArr));
    }

    public static hp e(double d) {
        return new DoubleStream(new com.annimon.stream.operator.a(new double[]{d}));
    }

    public static hp a(io ioVar) {
        hu.requireNonNull(ioVar);
        return new DoubleStream(new com.annimon.stream.operator.f(ioVar));
    }

    public static hp a(double d, ir irVar) {
        hu.requireNonNull(irVar);
        return new DoubleStream(new com.annimon.stream.operator.g(d, irVar));
    }

    public static hp a(double d, in inVar, ir irVar) {
        hu.requireNonNull(inVar);
        return a(d, irVar).c(inVar);
    }

    public static hp a(hp hpVar, hp hpVar2) {
        hu.requireNonNull(hpVar);
        hu.requireNonNull(hpVar2);
        return new DoubleStream(new com.annimon.stream.operator.b(hpVar.aqn, hpVar2.aqn)).j(ko.a(hpVar, hpVar2));
    }

    private hp(kx.a aVar) {
        this(null, aVar);
    }

    hp(kq kqVar, kx.a aVar) {
        this.aqo = kqVar;
        this.aqn = aVar;
    }

    public kx.a uc() {
        return this.aqn;
    }

    public <R> R f(is<hp, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public ib<Double> ud() {
        return new Stream<>(this.aqo, this.aqn);
    }

    public hp a(in inVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.d(this.aqn, inVar));
    }

    public hp b(in inVar) {
        return a(in.a.k(inVar));
    }

    public hp a(ir irVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.i(this.aqn, irVar));
    }

    public <R> ib<R> a(im<? extends R> imVar) {
        return new Stream<>(this.aqo, new com.annimon.stream.operator.l(this.aqn, imVar));
    }

    public hs a(ip ipVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.j(this.aqn, ipVar));
    }

    public ht a(iq iqVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.k(this.aqn, iqVar));
    }

    public hp b(im<? extends DoubleStream> imVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.e(this.aqn, imVar));
    }

    public hp ue() {
        return ud().vc().f(aqp);
    }

    public hp uf() {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.r(this.aqn));
    }

    public hp f(Comparator<Double> comparator) {
        return ud().i(comparator).f(aqp);
    }

    public hp bO(int i) {
        if (i > 0) {
            return i == 1 ? this : new DoubleStream(this.aqo, new com.annimon.stream.operator.n(this.aqn, i));
        }
        throw new IllegalArgumentException("stepWidth cannot be zero or negative");
    }

    public hp a(il ilVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.m(this.aqn, ilVar));
    }

    public hp a(ik ikVar) {
        hu.requireNonNull(ikVar);
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.o(this.aqn, ikVar));
    }

    public hp a(double d, ik ikVar) {
        hu.requireNonNull(ikVar);
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.p(this.aqn, d, ikVar));
    }

    public hp c(in inVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.t(this.aqn, inVar));
    }

    public hp d(in inVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.s(this.aqn, inVar));
    }

    public hp e(in inVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.c(this.aqn, inVar));
    }

    public hp E(long j) {
        if (j < 0) {
            throw new IllegalArgumentException("maxSize cannot be negative");
        }
        if (j == 0) {
            return ub();
        }
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.h(this.aqn, j));
    }

    public hp F(long j) {
        if (j >= 0) {
            return j == 0 ? this : new DoubleStream(this.aqo, new com.annimon.stream.operator.q(this.aqn, j));
        }
        throw new IllegalArgumentException("n cannot be negative");
    }

    public void b(il ilVar) {
        while (this.aqn.hasNext()) {
            ilVar.accept(this.aqn.nextDouble());
        }
    }

    public double b(double d, ik ikVar) {
        while (this.aqn.hasNext()) {
            d = ikVar.applyAsDouble(d, this.aqn.nextDouble());
        }
        return d;
    }

    public hx b(ik ikVar) {
        boolean z = false;
        double d = 0.0d;
        while (this.aqn.hasNext()) {
            double nextDouble = this.aqn.nextDouble();
            if (z) {
                d = ikVar.applyAsDouble(d, nextDouble);
            } else {
                z = true;
                d = nextDouble;
            }
        }
        return z ? hx.f(d) : hx.uN();
    }

    public double[] toArray() {
        return kp.b(this.aqn);
    }

    public <R> R a(js<R> jsVar, jo<R> joVar) {
        R r = jsVar.get();
        while (this.aqn.hasNext()) {
            joVar.accept(r, this.aqn.nextDouble());
        }
        return r;
    }

    public double sum() {
        double d = 0.0d;
        while (this.aqn.hasNext()) {
            d += this.aqn.nextDouble();
        }
        return d;
    }

    public hx ug() {
        return b(new DoubleBinaryOperator() { // from class: def.hp.2
            @Override // def.ik
            public double applyAsDouble(double d, double d2) {
                return Math.min(d, d2);
            }
        });
    }

    public hx uh() {
        return b(new DoubleBinaryOperator() { // from class: def.hp.3
            @Override // def.ik
            public double applyAsDouble(double d, double d2) {
                return Math.max(d, d2);
            }
        });
    }

    public long count() {
        long j = 0;
        while (this.aqn.hasNext()) {
            this.aqn.nextDouble();
            j++;
        }
        return j;
    }

    public hx ui() {
        double d = 0.0d;
        long j = 0;
        while (this.aqn.hasNext()) {
            d += this.aqn.nextDouble();
            j++;
        }
        if (j == 0) {
            return hx.uN();
        }
        double d2 = j;
        Double.isNaN(d2);
        return hx.f(d / d2);
    }

    public boolean f(in inVar) {
        while (this.aqn.hasNext()) {
            if (inVar.test(this.aqn.nextDouble())) {
                return true;
            }
        }
        return false;
    }

    public boolean g(in inVar) {
        while (this.aqn.hasNext()) {
            if (!inVar.test(this.aqn.nextDouble())) {
                return false;
            }
        }
        return true;
    }

    public boolean h(in inVar) {
        while (this.aqn.hasNext()) {
            if (inVar.test(this.aqn.nextDouble())) {
                return false;
            }
        }
        return true;
    }

    public hx uj() {
        if (this.aqn.hasNext()) {
            return hx.f(this.aqn.nextDouble());
        }
        return hx.uN();
    }

    public hx uk() {
        return b(new DoubleBinaryOperator() { // from class: def.hp.4
            @Override // def.ik
            public double applyAsDouble(double d, double d2) {
                return d2;
            }
        });
    }

    public double ul() {
        if (!this.aqn.hasNext()) {
            throw new NoSuchElementException("DoubleStream contains no element");
        }
        double nextDouble = this.aqn.nextDouble();
        if (this.aqn.hasNext()) {
            throw new IllegalStateException("DoubleStream contains more than one element");
        }
        return nextDouble;
    }

    public hx um() {
        if (!this.aqn.hasNext()) {
            return hx.uN();
        }
        double nextDouble = this.aqn.nextDouble();
        if (this.aqn.hasNext()) {
            throw new IllegalStateException("DoubleStream contains more than one element");
        }
        return hx.f(nextDouble);
    }

    public hp j(Runnable runnable) {
        kq kqVar;
        hu.requireNonNull(runnable);
        if (this.aqo == null) {
            kqVar = new Params();
            kqVar.ase = runnable;
        } else {
            kqVar = this.aqo;
            kqVar.ase = ko.a(kqVar.ase, runnable);
        }
        return new DoubleStream(kqVar, this.aqn);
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
