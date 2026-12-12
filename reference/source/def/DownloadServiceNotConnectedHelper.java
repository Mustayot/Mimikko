/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aoy
 * 原始类名 : DownloadServiceNotConnectedHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aoy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Notification;

/* compiled from: DownloadServiceNotConnectedHelper.java */
/* loaded from: classes3.dex */
public class DownloadServiceNotConnectedHelper {
    private static final String bBi = ", but the download service isn't connected yet.";
    private static final String bBj = "\nYou can use FileDownloader#isServiceConnected() to check whether the service has been connected, \nbesides you can use following functions easier to control your code invoke after the service has been connected: \n1. FileDownloader#bindService(Runnable)\n2. FileDownloader#insureServiceBind()\n3. FileDownloader#insureServiceBindAsync()";

    public static boolean c(String str, String str2, boolean z) {
        log("request start the task([%s], [%s], [%B]) in the download service", str, str2, Boolean.valueOf(z));
        return false;
    }

    public static boolean hZ(int i) {
        log("request pause the task[%d] in the download service", Integer.valueOf(i));
        return false;
    }

    public static boolean I(String str, String str2) {
        log("request check the task([%s], [%s]) is downloading in the download service", str, str2);
        return false;
    }

    public static long ia(int i) {
        log("request get the downloaded so far byte for the task[%d] in the download service", Integer.valueOf(i));
        return 0L;
    }

    public static long hQ(int i) {
        log("request get the total byte for the task[%d] in the download service", Integer.valueOf(i));
        return 0L;
    }

    public static byte ib(int i) {
        log("request get the status for the task[%d] in the download service", Integer.valueOf(i));
        return (byte) 0;
    }

    public static void SS() {
        log("request pause all tasks in the download service", new Object[0]);
    }

    public static boolean isIdle() {
        log("request check the download service is idle", new Object[0]);
        return true;
    }

    public static void startForeground(int i, Notification notification) {
        log("request set the download service as the foreground service([%d],[%s]),", Integer.valueOf(i), notification);
    }

    public static void stopForeground(boolean z) {
        log("request cancel the foreground status[%B] for the download service", Boolean.valueOf(z));
    }

    public static boolean ic(int i) {
        log("request set the max network thread count[%d] in the download service", Integer.valueOf(i));
        return false;
    }

    public static boolean id(int i) {
        log("request clear the task[%d] data in the database", Integer.valueOf(i));
        return false;
    }

    public static boolean Vv() {
        log("request clear all tasks data in the database", new Object[0]);
        return false;
    }

    private static void log(String str, Object... objArr) {
        apc.d(aoy.class, str + bBi + bBj, objArr);
    }
}
