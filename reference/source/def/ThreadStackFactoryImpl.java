/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cgy
 * 原始类名 : ThreadStackFactoryImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cgy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Stack;

/* compiled from: ThreadStackFactoryImpl.java */
/* loaded from: classes3.dex */
public class ThreadStackFactoryImpl implements ThreadStackFactory {

    /* compiled from: ThreadStackFactoryImpl.java */
    /* renamed from: def.cgy$1, reason: invalid class name */
    class AnonymousClass1 {
    }

    /* compiled from: ThreadStackFactoryImpl.java */
    private static class ArchTaskExecutor extends ThreadLocal implements ThreadStack {
        private b() {
        }

        b(AnonymousClass1 anonymousClass1) {
            this();
        }

        @Override // java.lang.ThreadLocal
        public Object initialValue() {
            return new Stack();
        }

        @Override // def.cgw
        public Stack aWU() {
            return (Stack) get();
        }

        @Override // def.cgw
        public void aXc() {
            remove();
        }
    }

    @Override // def.cgx
    public cgw aXd() {
        return new ArchTaskExecutor(null);
    }

    /* compiled from: ThreadStackFactoryImpl.java */
    private static class R extends ThreadLocal implements ThreadCounter {
        private a() {
        }

        a(AnonymousClass1 anonymousClass1) {
            this();
        }

        @Override // java.lang.ThreadLocal
        public Object initialValue() {
            return new C0145a();
        }

        public C0145a aXf() {
            return (C0145a) get();
        }

        @Override // def.cgu
        public void aXa() {
            remove();
        }

        @Override // def.cgu
        public void aWO() {
            aXf().value++;
        }

        @Override // def.cgu
        public void aWP() {
            C0145a aXf = aXf();
            aXf.value--;
        }

        @Override // def.cgu
        public boolean aWZ() {
            return aXf().value != 0;
        }

        /* compiled from: ThreadStackFactoryImpl.java */
        /* renamed from: def.cgy$a$a, reason: collision with other inner class name */
        static class C0145a {
            protected int value = 0;

            C0145a() {
            }
        }
    }

    @Override // def.cgx
    public cgu aXe() {
        return new R(null);
    }
}
