/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hs
 * 原始类名 : IntStream
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/hs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.IntPredicate;
import def.PrimitiveIterator;
import java.io.Closeable;
import java.util.Comparator;
import java.util.NoSuchElementException;

/* compiled from: IntStream.java */
/* loaded from: classes3.dex */
public final class IntStream implements Closeable {
    private static final hs aqs = new IntStream(new PrimitiveIterator.b() { // from class: def.hs.1
        @Override // java.util.Iterator
        public boolean hasNext() {
            return false;
        }

        @Override // def.kx.b
        public int nextInt() {
            return 0;
        }
    });
    private static final kk<Integer> aqu = new ToIntFunction<Integer>() { // from class: def.hs.5
        @Override // def.kk
        /* renamed from: a, reason: merged with bridge method [inline-methods] */
        public int applyAsInt(Integer num) {
            return num.intValue();
        }
    };
    private final kq aqo;
    private final kx.b aqt;

    public static hs uq() {
        return aqs;
    }

    public static hs a(kx.b bVar) {
        hu.requireNonNull(bVar);
        return new IntStream(bVar);
    }

    public static hs e(int... iArr) {
        hu.requireNonNull(iArr);
        if (iArr.length == 0) {
            return uq();
        }
        return new IntStream(new com.annimon.stream.operator.u(iArr));
    }

    public static hs bP(int i) {
        return new IntStream(new com.annimon.stream.operator.u(new int[]{i}));
    }

    public static hs e(CharSequence charSequence) {
        return new IntStream(new com.annimon.stream.operator.v(charSequence));
    }

    public static hs ab(int i, int i2) {
        if (i >= i2) {
            return uq();
        }
        return ac(i, i2 - 1);
    }

    public static hs ac(int i, int i2) {
        if (i > i2) {
            return uq();
        }
        if (i == i2) {
            return bP(i);
        }
        return new IntStream(new com.annimon.stream.operator.ai(i, i2));
    }

    public static hs a(jc jcVar) {
        hu.requireNonNull(jcVar);
        return new IntStream(new com.annimon.stream.operator.aa(jcVar));
    }

    public static hs a(int i, jf jfVar) {
        hu.requireNonNull(jfVar);
        return new IntStream(new com.annimon.stream.operator.ab(i, jfVar));
    }

    public static hs a(int i, jb jbVar, jf jfVar) {
        hu.requireNonNull(jbVar);
        return a(i, jfVar).c(jbVar);
    }

    public static hs a(hs hsVar, hs hsVar2) {
        hu.requireNonNull(hsVar);
        hu.requireNonNull(hsVar2);
        return new IntStream(new com.annimon.stream.operator.w(hsVar.aqt, hsVar2.aqt)).k(ko.a(hsVar, hsVar2));
    }

    private hs(kx.b bVar) {
        this(null, bVar);
    }

    hs(kq kqVar, kx.b bVar) {
        this.aqo = kqVar;
        this.aqt = bVar;
    }

    public kx.b ur() {
        return this.aqt;
    }

    public <R> R f(is<hs, R> isVar) {
        hu.requireNonNull(isVar);
        return isVar.apply(this);
    }

    public ib<Integer> ud() {
        return new Stream<>(this.aqo, this.aqt);
    }

    public hs a(jb jbVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.y(this.aqt, jbVar));
    }

    public hs b(jb jbVar) {
        return a(jb.a.k(jbVar));
    }

    public hs a(jf jfVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.ad(this.aqt, jfVar));
    }

    public <R> ib<R> a(ja<? extends R> jaVar) {
        return new Stream<>(this.aqo, new com.annimon.stream.operator.ag(this.aqt, jaVar));
    }

    public ht a(je jeVar) {
        return new LongStream(this.aqo, new com.annimon.stream.operator.af(this.aqt, jeVar));
    }

    public hp a(jd jdVar) {
        return new DoubleStream(this.aqo, new com.annimon.stream.operator.ae(this.aqt, jdVar));
    }

    public hs b(ja<? extends IntStream> jaVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.z(this.aqt, jaVar));
    }

    public hs us() {
        return ud().vc().f(aqu);
    }

    public hs ut() {
        return new IntStream(this.aqo, new com.annimon.stream.operator.an(this.aqt));
    }

    public hs g(Comparator<Integer> comparator) {
        return ud().i(comparator).f(aqu);
    }

    public hs bQ(int i) {
        if (i > 0) {
            return i == 1 ? this : new IntStream(this.aqo, new com.annimon.stream.operator.aj(this.aqt, i));
        }
        throw new IllegalArgumentException("stepWidth cannot be zero or negative");
    }

    public hs a(iz izVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.ah(this.aqt, izVar));
    }

    public hs a(iy iyVar) {
        hu.requireNonNull(iyVar);
        return new IntStream(this.aqo, new com.annimon.stream.operator.ak(this.aqt, iyVar));
    }

    public hs a(int i, iy iyVar) {
        hu.requireNonNull(iyVar);
        return new IntStream(this.aqo, new com.annimon.stream.operator.al(this.aqt, i, iyVar));
    }

    public hs c(jb jbVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.ap(this.aqt, jbVar));
    }

    public hs d(jb jbVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.ao(this.aqt, jbVar));
    }

    public hs e(jb jbVar) {
        return new IntStream(this.aqo, new com.annimon.stream.operator.x(this.aqt, jbVar));
    }

    public hs G(long j) {
        if (j < 0) {
            throw new IllegalArgumentException("maxSize cannot be negative");
        }
        if (j == 0) {
            return uq();
        }
        return new IntStream(this.aqo, new com.annimon.stream.operator.ac(this.aqt, j));
    }

    public hs H(long j) {
        if (j >= 0) {
            return j == 0 ? this : new IntStream(this.aqo, new com.annimon.stream.operator.am(this.aqt, j));
        }
        throw new IllegalArgumentException("n cannot be negative");
    }

    public void b(iz izVar) {
        while (this.aqt.hasNext()) {
            izVar.accept(this.aqt.nextInt());
        }
    }

    public int b(int i, iy iyVar) {
        while (this.aqt.hasNext()) {
            i = iyVar.applyAsInt(i, this.aqt.nextInt());
        }
        return i;
    }

    public hy b(iy iyVar) {
        boolean z = false;
        int i = 0;
        while (this.aqt.hasNext()) {
            int nextInt = this.aqt.nextInt();
            if (z) {
                i = iyVar.applyAsInt(i, nextInt);
            } else {
                z = true;
                i = nextInt;
            }
        }
        return z ? hy.bS(i) : hy.uP();
    }

    public int[] toArray() {
        return kp.b(this.aqt);
    }

    public <R> R a(js<R> jsVar, jp<R> jpVar) {
        R r = jsVar.get();
        while (this.aqt.hasNext()) {
            jpVar.accept(r, this.aqt.nextInt());
        }
        return r;
    }

    public int sum() {
        int i = 0;
        while (this.aqt.hasNext()) {
            i += this.aqt.nextInt();
        }
        return i;
    }

    public hy uu() {
        return b(new IntBinaryOperator() { // from class: def.hs.2
            @Override // def.iy
            public int applyAsInt(int i, int i2) {
                return i < i2 ? i : i2;
            }
        });
    }

    public hy uv() {
        return b(new IntBinaryOperator() { // from class: def.hs.3
            @Override // def.iy
            public int applyAsInt(int i, int i2) {
                return i > i2 ? i : i2;
            }
        });
    }

    public long count() {
        long j = 0;
        while (this.aqt.hasNext()) {
            this.aqt.nextInt();
            j++;
        }
        return j;
    }

    public boolean f(jb jbVar) {
        while (this.aqt.hasNext()) {
            if (jbVar.test(this.aqt.nextInt())) {
                return true;
            }
        }
        return false;
    }

    public boolean g(jb jbVar) {
        while (this.aqt.hasNext()) {
            if (!jbVar.test(this.aqt.nextInt())) {
                return false;
            }
        }
        return true;
    }

    public boolean h(jb jbVar) {
        while (this.aqt.hasNext()) {
            if (jbVar.test(this.aqt.nextInt())) {
                return false;
            }
        }
        return true;
    }

    public hy uw() {
        if (this.aqt.hasNext()) {
            return hy.bS(this.aqt.nextInt());
        }
        return hy.uP();
    }

    public hy ux() {
        return b(new IntBinaryOperator() { // from class: def.hs.4
            @Override // def.iy
            public int applyAsInt(int i, int i2) {
                return i2;
            }
        });
    }

    public int uy() {
        if (this.aqt.hasNext()) {
            int nextInt = this.aqt.nextInt();
            if (this.aqt.hasNext()) {
                throw new IllegalStateException("IntStream contains more than one element");
            }
            return nextInt;
        }
        throw new NoSuchElementException("IntStream contains no element");
    }

    public hy uz() {
        if (this.aqt.hasNext()) {
            int nextInt = this.aqt.nextInt();
            if (this.aqt.hasNext()) {
                throw new IllegalStateException("IntStream contains more than one element");
            }
            return hy.bS(nextInt);
        }
        return hy.uP();
    }

    public hs k(Runnable runnable) {
        kq kqVar;
        hu.requireNonNull(runnable);
        if (this.aqo == null) {
            kqVar = new Params();
            kqVar.ase = runnable;
        } else {
            kqVar = this.aqo;
            kqVar.ase = ko.a(kqVar.ase, runnable);
        }
        return new IntStream(kqVar, this.aqt);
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
