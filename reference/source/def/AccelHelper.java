/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.auf
 * 原始类名 : AccelHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/auf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.hardware.Sensor;
import android.hardware.SensorEvent;
import android.hardware.SensorEventListener;
import android.hardware.SensorManager;
import android.os.Build;
import android.view.Display;
import android.view.WindowManager;

/* compiled from: AccelHelper.java */
/* loaded from: classes3.dex */
public class AccelHelper {
    private static float bPA = 0.0f;
    private static float bPB = 0.0f;
    private static float bPC = 0.0f;
    private static float bPD = 0.0f;
    private static long bPE = -1;
    private static float bPF;
    private static float bPv;
    private static float bPw;
    private static float bPx;
    private static float bPy;
    private static float bPz;
    private SensorManager bPH;
    private boolean bPK;
    private final Context bPL;
    private final Sensor bPM;
    private final Sensor bPN;
    private float[] bPI = new float[3];
    private float[] bPJ = new float[3];
    private float[] bPO = new float[3];
    private b bPG = new ArchTaskExecutor();

    private float aS(float f) {
        return f > 0.0f ? f : -f;
    }

    public auf(Context context) {
        this.bPH = (SensorManager) context.getSystemService(com.umeng.commonsdk.proguard.g.aa);
        this.bPL = context;
        if (this.bPH.getSensorList(1).size() > 0 && this.bPH.getSensorList(2).size() > 0) {
            this.bPM = this.bPH.getSensorList(1).get(0);
            this.bPN = this.bPH.getSensorList(2).get(0);
        } else {
            this.bPM = null;
            this.bPN = null;
        }
        start();
    }

    public float Yv() {
        return bPF;
    }

    public void Yw() {
        bPF = 0.0f;
    }

    public void start() {
        try {
            if (this.bPM != null && this.bPN != null) {
                this.bPH.registerListener(this.bPG, this.bPN, 3);
                this.bPH.registerListener(this.bPG, this.bPM, 3);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void stop() {
        try {
            this.bPH.unregisterListener(this.bPG);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static int cx(Context context) {
        return a.YA().a(((WindowManager) context.getSystemService("window")).getDefaultDisplay());
    }

    public void k(float f, float f2, float f3) {
        bPy = f;
        bPz = f2;
        bPA = f3;
        bPF = (bPF * 0.7f) + ((aS(bPy - bPB) + aS(bPz - bPC) + aS(bPA - bPD)) * 0.3f);
        bPB = bPy;
        bPC = bPz;
        bPD = bPA;
    }

    public void update() {
        float f = bPy - bPv;
        float f2 = bPz - bPw;
        float f3 = bPA - bPx;
        if (f > 0.04f) {
            f = 0.04f;
        }
        if (f < -0.04f) {
            f = -0.04f;
        }
        if (f2 > 0.04f) {
            f2 = 0.04f;
        }
        if (f2 < -0.04f) {
            f2 = -0.04f;
        }
        if (f3 > 0.04f) {
            f3 = 0.04f;
        }
        if (f3 < -0.04f) {
            f3 = -0.04f;
        }
        bPv += f;
        bPw += f2;
        bPx += f3;
        long aMp = bvl.aMp();
        long j = aMp - bPE;
        bPE = aMp;
        float f4 = ((j * 0.2f) * 60.0f) / 1000.0f;
        float f5 = f4 <= 0.5f ? f4 : 0.5f;
        float f6 = 1.0f - f5;
        this.bPO[0] = (bPv * f5) + (this.bPO[0] * f6);
        this.bPO[1] = (bPw * f5) + (this.bPO[1] * f6);
        this.bPO[2] = (bPx * f5) + (this.bPO[2] * f6);
    }

    public float Yx() {
        return this.bPO[0];
    }

    public float Yy() {
        return this.bPO[1];
    }

    public float Yz() {
        return this.bPO[2];
    }

    /* compiled from: AccelHelper.java */
    private static class R {

        /* compiled from: AccelHelper.java */
        private interface DefaultTaskExecutor {
            int a(Display display);
        }

        private a() {
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static c YA() {
            if (Build.VERSION.SDK_INT >= 8) {
                return new ArchTaskExecutor();
            }
            return new C0138a();
        }

        /* compiled from: AccelHelper.java */
        private static class ArchTaskExecutor implements DefaultTaskExecutor {
            private b() {
            }

            @Override // def.auf.a.c
            public int a(Display display) {
                return display.getRotation();
            }
        }

        /* compiled from: AccelHelper.java */
        /* renamed from: def.auf$a$a, reason: collision with other inner class name */
        private static class C0138a implements DefaultTaskExecutor {
            private C0138a() {
            }

            @Override // def.auf.a.c
            public int a(Display display) {
                return display.getOrientation() == 0 ? 0 : 1;
            }
        }
    }

    /* compiled from: AccelHelper.java */
    private class ArchTaskExecutor implements SensorEventListener {
        @Override // android.hardware.SensorEventListener
        public void onAccuracyChanged(Sensor sensor, int i) {
        }

        private b() {
        }

        @Override // android.hardware.SensorEventListener
        public void onSensorChanged(SensorEvent sensorEvent) {
            float f;
            float f2;
            switch (sensorEvent.sensor.getType()) {
                case 1:
                    auf.this.bPI = (float[]) sensorEvent.values.clone();
                    break;
                case 2:
                    auf.this.bPJ = (float[]) sensorEvent.values.clone();
                    auf.this.bPK = true;
                    break;
            }
            if (auf.this.bPJ == null || auf.this.bPI == null || !auf.this.bPK) {
                return;
            }
            auf.this.bPK = false;
            SensorManager.getRotationMatrix(new float[16], new float[16], auf.this.bPI, auf.this.bPJ);
            int cx = auf.cx(auf.this.bPL);
            float f3 = 0.0f;
            if (cx == 0) {
                f3 = (-auf.this.bPI[0]) / 9.80665f;
                f = (-auf.this.bPI[1]) / 9.80665f;
                f2 = (-auf.this.bPI[2]) / 9.80665f;
            } else if (cx == 1) {
                f3 = auf.this.bPI[1] / 9.80665f;
                f = (-auf.this.bPI[0]) / 9.80665f;
                f2 = (-auf.this.bPI[2]) / 9.80665f;
            } else if (cx == 2) {
                f3 = auf.this.bPI[0] / 9.80665f;
                f = auf.this.bPI[1] / 9.80665f;
                f2 = (-auf.this.bPI[2]) / 9.80665f;
            } else if (cx == 3) {
                f3 = (-auf.this.bPI[1]) / 9.80665f;
                f = auf.this.bPI[0] / 9.80665f;
                f2 = (-auf.this.bPI[2]) / 9.80665f;
            } else {
                f = 0.0f;
                f2 = 0.0f;
            }
            auf.this.k(f3, f, f2);
        }
    }
}
