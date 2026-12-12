/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mz
 * 原始类名 : DiskCacheWriteLocker
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Map;
import java.util.Queue;
import java.util.concurrent.locks.Lock;
import java.util.concurrent.locks.ReentrantLock;

/* compiled from: DiskCacheWriteLocker.java */
/* loaded from: classes.dex */
final class DiskCacheWriteLocker {
    private final Map<String, a> aBJ = new HashMap();
    private final b aBK = new ArchTaskExecutor();

    mz() {
    }

    void aU(String str) {
        a aVar;
        synchronized (this) {
            aVar = this.aBJ.get(str);
            if (aVar == null) {
                aVar = this.aBK.yo();
                this.aBJ.put(str, aVar);
            }
            aVar.aBL++;
        }
        aVar.lock.lock();
    }

    void aV(String str) {
        a aVar;
        synchronized (this) {
            aVar = (a) rx.checkNotNull(this.aBJ.get(str));
            if (aVar.aBL < 1) {
                throw new IllegalStateException("Cannot release a lock that is not held, safeKey: " + str + ", interestedThreads: " + aVar.aBL);
            }
            aVar.aBL--;
            if (aVar.aBL == 0) {
                a remove = this.aBJ.remove(str);
                if (!remove.equals(aVar)) {
                    throw new IllegalStateException("Removed the wrong lock, expected to remove: " + aVar + ", but actually removed: " + remove + ", safeKey: " + str);
                }
                this.aBK.a(remove);
            }
        }
        aVar.lock.unlock();
    }

    /* compiled from: DiskCacheWriteLocker.java */
    private static class R {
        int aBL;
        final Lock lock = new ReentrantLock();

        a() {
        }
    }

    /* compiled from: DiskCacheWriteLocker.java */
    private static class ArchTaskExecutor {
        private static final int aBM = 10;
        private final Queue<a> aBN = new ArrayDeque();

        b() {
        }

        a yo() {
            a poll;
            synchronized (this.aBN) {
                poll = this.aBN.poll();
            }
            return poll == null ? new R() : poll;
        }

        void a(a aVar) {
            synchronized (this.aBN) {
                if (this.aBN.size() < 10) {
                    this.aBN.offer(aVar);
                }
            }
        }
    }
}
