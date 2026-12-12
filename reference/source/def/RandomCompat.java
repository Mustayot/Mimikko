/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ia
 * 原始类名 : RandomCompat
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ia.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Random;

/* compiled from: RandomCompat.java */
/* loaded from: classes3.dex */
public final class RandomCompat {
    private final Random random;

    public ia() {
        this.random = new Random();
    }

    public ia(long j) {
        this.random = new Random(j);
    }

    public ia(Random random) {
        this.random = random;
    }

    public Random uT() {
        return this.random;
    }

    public hs M(long j) {
        if (j < 0) {
            throw new IllegalArgumentException();
        }
        if (j == 0) {
            return hs.uq();
        }
        return uU().G(j);
    }

    public ht N(long j) {
        if (j < 0) {
            throw new IllegalArgumentException();
        }
        if (j == 0) {
            return ht.uA();
        }
        return uV().J(j);
    }

    public hp O(long j) {
        if (j < 0) {
            throw new IllegalArgumentException();
        }
        if (j == 0) {
            return hp.ub();
        }
        return uW().E(j);
    }

    public hs uU() {
        return hs.a(new IntSupplier() { // from class: def.ia.1
            @Override // def.jc
            public int getAsInt() {
                return ia.this.random.nextInt();
            }
        });
    }

    public ht uV() {
        return ht.a(new LongSupplier() { // from class: def.ia.2
            @Override // def.jk
            public long getAsLong() {
                return ia.this.random.nextLong();
            }
        });
    }

    public hp uW() {
        return hp.a(new DoubleSupplier() { // from class: def.ia.3
            @Override // def.io
            public double getAsDouble() {
                return ia.this.random.nextDouble();
            }
        });
    }

    public hs a(long j, int i, int i2) {
        if (j < 0) {
            throw new IllegalArgumentException();
        }
        if (j == 0) {
            return hs.uq();
        }
        return ae(i, i2).G(j);
    }

    public ht b(long j, long j2, long j3) {
        if (j < 0) {
            throw new IllegalArgumentException();
        }
        if (j == 0) {
            return ht.uA();
        }
        return h(j2, j3).J(j);
    }

    public hp a(long j, double d, double d2) {
        if (j < 0) {
            throw new IllegalArgumentException();
        }
        if (j == 0) {
            return hp.ub();
        }
        return e(d, d2).E(j);
    }

    public hs ae(final int i, final int i2) {
        if (i >= i2) {
            throw new IllegalArgumentException();
        }
        return hs.a(new IntSupplier() { // from class: def.ia.4
            private final int aqJ;

            {
                this.aqJ = i2 - i;
            }

            @Override // def.jc
            public int getAsInt() {
                if (this.aqJ >= 0) {
                    return i + ia.this.random.nextInt(this.aqJ);
                }
                while (true) {
                    int nextInt = ia.this.random.nextInt();
                    if (i < nextInt && nextInt < i2) {
                        return nextInt;
                    }
                }
            }
        });
    }

    public ht h(final long j, final long j2) {
        if (j >= j2) {
            throw new IllegalArgumentException();
        }
        return ht.a(new LongSupplier() { // from class: def.ia.5
            private final long aqM;
            private final long aqN;

            {
                this.aqM = j2 - j;
                this.aqN = this.aqM - 1;
            }

            @Override // def.jk
            public long getAsLong() {
                long nextLong = ia.this.random.nextLong();
                if ((this.aqM & this.aqN) == 0) {
                    return (nextLong & this.aqN) + j;
                }
                if (this.aqM > 0) {
                    while (true) {
                        long j3 = nextLong >>> 1;
                        long j4 = this.aqN + j3;
                        long j5 = j3 % this.aqM;
                        if (j4 - j5 < 0) {
                            nextLong = ia.this.random.nextLong();
                        } else {
                            return j5 + j;
                        }
                    }
                } else {
                    while (true) {
                        if (j < nextLong && nextLong < j2) {
                            return nextLong;
                        }
                        nextLong = ia.this.random.nextLong();
                    }
                }
            }
        });
    }

    public hp e(final double d, final double d2) {
        if (d >= d2) {
            throw new IllegalArgumentException();
        }
        return hp.a(new DoubleSupplier() { // from class: def.ia.6
            private final double aqQ;

            {
                this.aqQ = d2 - d;
            }

            @Override // def.io
            public double getAsDouble() {
                double nextDouble = (ia.this.random.nextDouble() * this.aqQ) + d;
                return nextDouble >= d2 ? Double.longBitsToDouble(Double.doubleToLongBits(d2) - 1) : nextDouble;
            }
        });
    }
}
