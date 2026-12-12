package jp.live2d;

import com.mimikko.mimikkoui.launcher_core_service.LauncherDefine;
import def.buq;
import java.io.PrintStream;

/* loaded from: classes2.dex */
public class Live2D {
    static int c = 0;
    public static final String dLt = "2.0.06";
    public static final int dLu = 200000000;
    private static final Boolean dLr = false;
    private static final Boolean dLs = false;
    public static boolean dLv = true;
    public static boolean dLw = true;
    public static boolean dLx = false;
    public static boolean dLy = true;
    public static boolean dLz = true;
    public static boolean dLA = true;
    public static boolean dLB = true;
    public static boolean dLC = true;
    public static boolean dLD = false;
    public static boolean dLE = false;
    public static boolean dLF = false;
    public static int dLG = 0;
    public static int dLH = 1000;
    public static int dLI = 1001;
    public static int dLJ = 1100;
    public static int dLK = 2000;
    public static int dLL = 2001;
    public static int dLM = 2002;
    public static int dLN = LauncherDefine.TAG_LOAD_INIT_EVENT;
    static DrawMethodVersion dLO = DrawMethodVersion.DEFAULT_2_1;
    static boolean b = true;

    public enum DrawMethodVersion {
        FORCE_2_0,
        FORCE_2_1,
        DEFAULT_2_0,
        DEFAULT_2_1;

        /* renamed from: values, reason: to resolve conflict with enum method */
        public static DrawMethodVersion[] valuesCustom() {
            DrawMethodVersion[] valuesCustom = values();
            int length = valuesCustom.length;
            DrawMethodVersion[] drawMethodVersionArr = new DrawMethodVersion[length];
            System.arraycopy(valuesCustom, 0, drawMethodVersionArr, 0, length);
            return drawMethodVersionArr;
        }
    }

    public static void a(DrawMethodVersion drawMethodVersion) {
        dLO = drawMethodVersion;
    }

    public static String aLo() {
        return dLt;
    }

    public static int aLp() {
        return dLu;
    }

    public static DrawMethodVersion aLq() {
        return dLO;
    }

    public static int getError() {
        int i = c;
        c = 0;
        return i;
    }

    public static void init() {
        PrintStream printStream;
        String str;
        if (b) {
            System.out.printf("Live2D version %s ", dLt);
            b = false;
            if (dLr.booleanValue()) {
                printStream = System.out;
                str = "for Android\n";
            } else if (dLs.booleanValue()) {
                printStream = System.out;
                str = "for JOGL\n";
            } else {
                printStream = System.out;
                str = "for Java\n";
            }
            printStream.printf(str, new Object[0]);
        }
    }

    public static void qV(int i) {
        c = i;
    }

    public void dispose() {
        buq.aLF();
    }
}
