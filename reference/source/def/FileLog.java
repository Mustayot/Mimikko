/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.hc
 * 原始类名 : FileLog
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/hc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.os.Handler;
import android.os.HandlerThread;
import android.os.Message;
import android.util.Log;
import android.util.Pair;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.PrintWriter;
import java.text.DateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* compiled from: FileLog.java */
/* loaded from: classes.dex */
public final class FileLog {
    private static final String acj = "log-";
    private static final long acm = 4194304;
    protected static final boolean aci = com.android.launcher3.bf.Jz;
    private static final DateFormat ack = DateFormat.getDateTimeInstance(3, 3);
    private static Handler sHandler = null;
    private static File acn = null;

    public static void d(File file) {
        if (aci) {
            synchronized (ack) {
                if (sHandler != null && !file.equals(acn)) {
                    ((HandlerThread) sHandler.getLooper().getThread()).quit();
                    sHandler = null;
                }
            }
        }
        acn = file;
    }

    public static void a(String str, String str2, Exception exc) {
        Log.d(str, str2, exc);
        c(str, str2, exc);
    }

    public static void d(String str, String str2) {
        Log.d(str, str2);
        x(str, str2);
    }

    public static void b(String str, String str2, Exception exc) {
        Log.e(str, str2, exc);
        c(str, str2, exc);
    }

    public static void e(String str, String str2) {
        Log.e(str, str2);
        x(str, str2);
    }

    public static void x(String str, String str2) {
        c(str, str2, null);
    }

    public static void c(String str, String str2, Exception exc) {
        if (aci) {
            String format = String.format("%s %s %s", ack.format(new Date()), str, str2);
            if (exc != null) {
                format = format + "\n" + Log.getStackTraceString(exc);
            }
            Message.obtain(getHandler(), 1, format).sendToTarget();
        }
    }

    private static Handler getHandler() {
        synchronized (ack) {
            if (sHandler == null) {
                HandlerThread handlerThread = new HandlerThread("file-logger");
                handlerThread.start();
                sHandler = new Handler(handlerThread.getLooper(), new R());
            }
        }
        return sHandler;
    }

    public static void a(PrintWriter printWriter) throws InterruptedException {
        if (aci) {
            CountDownLatch countDownLatch = new CountDownLatch(1);
            Message.obtain(getHandler(), 3, Pair.create(printWriter, countDownLatch)).sendToTarget();
            countDownLatch.await(2L, TimeUnit.SECONDS);
        }
    }

    /* compiled from: FileLog.java */
    /* loaded from: classes3.dex */
    private static class R implements Handler.Callback {
        private static final long aco = 5000;
        private static final int acp = 1;
        private static final int acq = 2;
        private static final int acr = 3;
        private String acs;
        private PrintWriter act;

        private a() {
            this.acs = null;
            this.act = null;
        }

        private void re() {
            com.android.launcher3.bf.b(this.act);
            this.act = null;
        }

        @Override // android.os.Handler.Callback
        public boolean handleMessage(Message message) {
            if (hc.acn == null || !hc.aci) {
                return true;
            }
            switch (message.what) {
                case 1:
                    Calendar calendar = Calendar.getInstance();
                    String str = hc.acj + (calendar.get(6) & 1);
                    if (!str.equals(this.acs)) {
                        re();
                    }
                    try {
                        if (this.act == null) {
                            this.acs = str;
                            File file = new File(hc.acn, str);
                            boolean z = false;
                            if (file.exists()) {
                                Calendar calendar2 = Calendar.getInstance();
                                calendar2.setTimeInMillis(file.lastModified());
                                calendar2.add(10, 36);
                                if (calendar.before(calendar2) && file.length() < hc.acm) {
                                    z = true;
                                }
                            }
                            this.act = new PrintWriter(new FileWriter(file, z));
                        }
                        this.act.println((String) message.obj);
                        this.act.flush();
                        hc.sHandler.removeMessages(2);
                        hc.sHandler.sendEmptyMessageDelayed(2, 5000L);
                        break;
                    } catch (Exception e) {
                        Log.e("FileLog", "Error writing logs to file", e);
                        re();
                        break;
                    }
                case 2:
                    re();
                    break;
                case 3:
                    re();
                    Pair pair = (Pair) message.obj;
                    if (pair.first != null) {
                        hc.a((PrintWriter) pair.first, "log-0");
                        hc.a((PrintWriter) pair.first, "log-1");
                    }
                    ((CountDownLatch) pair.second).countDown();
                    break;
            }
            return true;
            return true;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void a(PrintWriter printWriter, String str) {
        BufferedReader bufferedReader;
        File file = new File(acn, str);
        if (file.exists()) {
            try {
                bufferedReader = new BufferedReader(new FileReader(file));
            } catch (Exception unused) {
                bufferedReader = null;
            } catch (Throwable th) {
                th = th;
                bufferedReader = null;
            }
            try {
                printWriter.println();
                printWriter.println("--- logfile: " + str + " ---");
                while (true) {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    } else {
                        printWriter.println(readLine);
                    }
                }
            } catch (Exception unused2) {
            } catch (Throwable th2) {
                th = th2;
                com.android.launcher3.bf.b(bufferedReader);
                throw th;
            }
            com.android.launcher3.bf.b(bufferedReader);
        }
    }
}
