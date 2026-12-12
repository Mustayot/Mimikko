/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arh
 * 原始类名 : AMapSensorManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arh.smali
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

/* compiled from: AMapSensorManager.java */
/* loaded from: classes3.dex */
public final class AMapSensorManager implements SensorEventListener {
    private Context a;
    private SensorManager bEC;
    private Sensor bED;
    private Sensor bEE;
    private Sensor bEF;
    private boolean f = false;
    private double g = 0.0d;
    private float h = 0.0f;
    private float od = 1013.25f;
    private float bEG = 0.0f;
    private double bEH = 0.0d;
    private double bEI = 0.0d;
    private double bEJ = 0.0d;
    private double bEK = 0.0d;
    private double[] bEL = new double[3];
    private volatile double bEM = 0.0d;
    private long q = 0;
    private long r = 0;

    public arh(Context context) {
        this.a = null;
        this.bEC = null;
        this.bED = null;
        this.bEE = null;
        this.bEF = null;
        try {
            this.a = context;
            if (this.bEC == null) {
                this.bEC = (SensorManager) this.a.getSystemService(com.umeng.commonsdk.proguard.g.aa);
            }
            try {
                this.bED = this.bEC.getDefaultSensor(6);
            } catch (Throwable unused) {
            }
            try {
                this.bEE = this.bEC.getDefaultSensor(11);
            } catch (Throwable unused2) {
            }
            try {
                this.bEF = this.bEC.getDefaultSensor(1);
            } catch (Throwable unused3) {
            }
        } catch (Throwable th) {
            asj.b(th, "AMapSensorManager", "<init>");
        }
    }

    public final float Wh() {
        return this.h;
    }

    public final float Wi() {
        return this.bEG;
    }

    public final double Wj() {
        return this.bEK;
    }

    public final void a() {
        if (this.bEC == null || this.f) {
            return;
        }
        this.f = true;
        try {
            if (this.bED != null) {
                this.bEC.registerListener(this, this.bED, 3);
            }
        } catch (Throwable th) {
            asj.b(th, "AMapSensorManager", "registerListener mPressure");
        }
        try {
            if (this.bEE != null) {
                this.bEC.registerListener(this, this.bEE, 3);
            }
        } catch (Throwable th2) {
            asj.b(th2, "AMapSensorManager", "registerListener mRotationVector");
        }
        try {
            if (this.bEF != null) {
                this.bEC.registerListener(this, this.bEF, 1);
            }
        } catch (Throwable th3) {
            asj.b(th3, "AMapSensorManager", "registerListener mAcceleroMeterVector");
        }
    }

    public final void a(float f) {
        if (f <= 0.0f) {
            this.od = 1013.25f;
        } else {
            this.od = f;
        }
    }

    public final double b(double d) {
        return d + this.g;
    }

    public final void c() {
        if (this.bEC == null || !this.f) {
            return;
        }
        this.f = false;
        try {
            if (this.bED != null) {
                this.bEC.unregisterListener(this, this.bED);
            }
        } catch (Throwable unused) {
        }
        try {
            if (this.bEE != null) {
                this.bEC.unregisterListener(this, this.bEE);
            }
        } catch (Throwable unused2) {
        }
        try {
            if (this.bEF != null) {
                this.bEC.unregisterListener(this, this.bEF);
            }
        } catch (Throwable unused3) {
        }
    }

    public final void f() {
        try {
            c();
            this.bED = null;
            this.bEE = null;
            this.bEC = null;
            this.bEF = null;
            this.f = false;
        } catch (Throwable th) {
            asj.b(th, "AMapSensorManager", "destroy");
        }
    }

    @Override // android.hardware.SensorEventListener
    public final void onAccuracyChanged(Sensor sensor, int i) {
    }

    @Override // android.hardware.SensorEventListener
    public final void onSensorChanged(SensorEvent sensorEvent) {
        String str;
        String str2;
        float[] fArr;
        if (sensorEvent == null) {
            return;
        }
        int type = sensorEvent.sensor.getType();
        if (type != 1) {
            if (type == 6) {
                try {
                    if (this.bED != null) {
                        float[] fArr2 = (float[]) sensorEvent.values.clone();
                        if (fArr2 != null) {
                            this.h = fArr2[0];
                        }
                        if (fArr2 != null) {
                            this.g = asf.au(SensorManager.getAltitude(this.od, fArr2[0]));
                            return;
                        }
                        return;
                    }
                    return;
                } catch (Throwable th) {
                    th = th;
                    str = "AMapSensorManager";
                    str2 = "doComputeAltitude";
                }
            } else {
                if (type != 11) {
                    return;
                }
                try {
                    if (this.bEE == null || (fArr = (float[]) sensorEvent.values.clone()) == null) {
                        return;
                    }
                    float[] fArr3 = new float[9];
                    SensorManager.getRotationMatrixFromVector(fArr3, fArr);
                    SensorManager.getOrientation(fArr3, new float[3]);
                    this.bEG = (float) Math.toDegrees(r12[0]);
                    this.bEG = (float) Math.floor(this.bEG > 0.0f ? this.bEG : this.bEG + 360.0f);
                    return;
                } catch (Throwable th2) {
                    th = th2;
                    str = "AMapSensorManager";
                    str2 = "doComputeBearing";
                }
            }
            asj.b(th, str, str2);
            return;
        }
        try {
            if (this.bEF != null) {
                float[] fArr4 = (float[]) sensorEvent.values.clone();
                double[] dArr = this.bEL;
                double d = this.bEL[0] * 0.800000011920929d;
                double d2 = fArr4[0] * 0.19999999f;
                Double.isNaN(d2);
                dArr[0] = d + d2;
                double[] dArr2 = this.bEL;
                double d3 = this.bEL[1] * 0.800000011920929d;
                double d4 = fArr4[1] * 0.19999999f;
                Double.isNaN(d4);
                dArr2[1] = d3 + d4;
                double[] dArr3 = this.bEL;
                double d5 = this.bEL[2] * 0.800000011920929d;
                double d6 = fArr4[2] * 0.19999999f;
                Double.isNaN(d6);
                dArr3[2] = d5 + d6;
                double d7 = fArr4[0];
                double d8 = this.bEL[0];
                Double.isNaN(d7);
                this.bEH = d7 - d8;
                double d9 = fArr4[1];
                double d10 = this.bEL[1];
                Double.isNaN(d9);
                this.bEI = d9 - d10;
                double d11 = fArr4[2];
                double d12 = this.bEL[2];
                Double.isNaN(d11);
                this.bEJ = d11 - d12;
                long currentTimeMillis = System.currentTimeMillis();
                if (currentTimeMillis - this.q >= 100) {
                    double sqrt = Math.sqrt((this.bEH * this.bEH) + (this.bEI * this.bEI) + (this.bEJ * this.bEJ));
                    this.r++;
                    this.q = currentTimeMillis;
                    this.bEM += sqrt;
                    if (this.r >= 30) {
                        double d13 = this.bEM;
                        double d14 = this.r;
                        Double.isNaN(d14);
                        this.bEK = d13 / d14;
                        this.bEM = 0.0d;
                        this.r = 0L;
                    }
                }
            }
        } catch (Throwable th3) {
            asj.b(th3, "AMapSensorManager", "accelerometer");
        }
    }
}
