package com.amap.api.location;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.os.Build;
import android.text.TextUtils;
import def.aph;
import def.asg;
import def.asj;
import def.asx;
import java.io.File;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.math.BigDecimal;

/* compiled from: OffsetUtil.java */
/* loaded from: classes.dex */
public final class e {
    private static boolean a = false;
    private static double b = 3.141592653589793d;

    public static DPoint a(Context context, double d, double d2) {
        if (context == null) {
            return null;
        }
        return a(context, new DPoint(d2, d));
    }

    /* JADX WARN: Can't wrap try/catch for region: R(9:20|21|22|(6:32|33|25|26|27|28)|24|25|26|27|28) */
    /* JADX WARN: Code restructure failed: missing block: B:31:0x00c8, code lost:
    
        r8 = null;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static DPoint a(Context context, DPoint dPoint) {
        String str;
        if (context == null) {
            return null;
        }
        String a2 = asx.a(context, "libwgs2gcj.so");
        if (!TextUtils.isEmpty(a2) && new File(a2).exists() && !a) {
            try {
                System.load(a2);
                a = true;
            } catch (UnsatisfiedLinkError e) {
                if (e.getMessage().contains("64-bit instead of 32-bit") || e.getMessage().contains("32-bit instead of 64-bit")) {
                    try {
                        StringBuilder sb = new StringBuilder();
                        sb.append("Build.CPU_ABI=");
                        sb.append(Build.CPU_ABI);
                        sb.append("|");
                        if (Build.VERSION.SDK_INT >= 21) {
                            try {
                                ApplicationInfo applicationInfo = context.getApplicationInfo();
                                Field declaredField = Class.forName(ApplicationInfo.class.getName()).getDeclaredField("primaryCpuAbi");
                                declaredField.setAccessible(true);
                                str = (String) declaredField.get(applicationInfo);
                            } catch (Throwable unused) {
                                str = null;
                                sb.append("primaryCpuAbi=");
                                sb.append(str);
                                sb.append("|");
                                Method declaredMethod = Class.forName("dalvik.system.VMRuntime").getDeclaredMethod("getRuntime", new Class[0]);
                                declaredMethod.setAccessible(true);
                                Object invoke = declaredMethod.invoke(null, new Object[0]);
                                Method declaredMethod2 = Class.forName(invoke.getClass().getName()).getDeclaredMethod("is64Bit", new Class[0]);
                                declaredMethod2.setAccessible(true);
                                Boolean bool = (Boolean) declaredMethod2.invoke(invoke, new Object[0]);
                                sb.append("is64Bit=");
                                sb.append(bool);
                                sb.append("|");
                                sb.append(e.getMessage());
                                aph.a(asj.ej("loc"), sb.toString(), "abi");
                                return a(dPoint, a);
                            }
                            sb.append("primaryCpuAbi=");
                            sb.append(str);
                            sb.append("|");
                            Method declaredMethod3 = Class.forName("dalvik.system.VMRuntime").getDeclaredMethod("getRuntime", new Class[0]);
                            declaredMethod3.setAccessible(true);
                            Object invoke2 = declaredMethod3.invoke(null, new Object[0]);
                            Method declaredMethod22 = Class.forName(invoke2.getClass().getName()).getDeclaredMethod("is64Bit", new Class[0]);
                            declaredMethod22.setAccessible(true);
                            Boolean bool2 = (Boolean) declaredMethod22.invoke(invoke2, new Object[0]);
                            sb.append("is64Bit=");
                            sb.append(bool2);
                            sb.append("|");
                            sb.append(e.getMessage());
                            aph.a(asj.ej("loc"), sb.toString(), "abi");
                        }
                        str = null;
                        sb.append("primaryCpuAbi=");
                        sb.append(str);
                        sb.append("|");
                        Method declaredMethod32 = Class.forName("dalvik.system.VMRuntime").getDeclaredMethod("getRuntime", new Class[0]);
                        declaredMethod32.setAccessible(true);
                        Object invoke22 = declaredMethod32.invoke(null, new Object[0]);
                        Method declaredMethod222 = Class.forName(invoke22.getClass().getName()).getDeclaredMethod("is64Bit", new Class[0]);
                        declaredMethod222.setAccessible(true);
                        Boolean bool22 = (Boolean) declaredMethod222.invoke(invoke22, new Object[0]);
                        sb.append("is64Bit=");
                        sb.append(bool22);
                        sb.append("|");
                        sb.append(e.getMessage());
                        aph.a(asj.ej("loc"), sb.toString(), "abi");
                    } catch (Throwable unused2) {
                    }
                }
            } catch (Throwable th) {
                asj.b(th, "OffsetUtil", "offset");
            }
        }
        return a(dPoint, a);
    }

    private static DPoint a(DPoint dPoint, boolean z) {
        double longitude;
        double latitude;
        try {
            if (!asj.i(dPoint.getLatitude(), dPoint.getLongitude())) {
                return dPoint;
            }
            double[] dArr = new double[2];
            if (z) {
                try {
                    try {
                    } catch (Throwable th) {
                        asg.h(dPoint.getLongitude(), dPoint.getLatitude());
                        throw th;
                    }
                } catch (Throwable th2) {
                    asj.b(th2, "OffsetUtil", "cover part1");
                    longitude = dPoint.getLongitude();
                    latitude = dPoint.getLatitude();
                }
                if (CoordUtil.convertToGcj(new double[]{dPoint.getLongitude(), dPoint.getLatitude()}, dArr) != 0) {
                    longitude = dPoint.getLongitude();
                    latitude = dPoint.getLatitude();
                }
                return new DPoint(dArr[1], dArr[0]);
            }
            longitude = dPoint.getLongitude();
            latitude = dPoint.getLatitude();
            dArr = asg.h(longitude, latitude);
            return new DPoint(dArr[1], dArr[0]);
        } catch (Throwable th3) {
            asj.b(th3, "OffsetUtil", "cover part2");
            return dPoint;
        }
    }

    private static double b(double d) {
        return Math.sin(d * 3000.0d * (b / 180.0d)) * 2.0E-5d;
    }

    public static DPoint b(Context context, DPoint dPoint) {
        try {
            double longitude = ((long) (dPoint.getLongitude() * 100000.0d)) % 36000000;
            double latitude = ((long) (dPoint.getLatitude() * 100000.0d)) % 36000000;
            double d = -c(longitude, latitude);
            Double.isNaN(longitude);
            int i = (int) (d + longitude);
            double d2 = -d(longitude, latitude);
            Double.isNaN(latitude);
            double d3 = i;
            double d4 = (int) (d2 + latitude);
            double d5 = -c(d3, d4);
            Double.isNaN(longitude);
            double d6 = d5 + longitude;
            double d7 = longitude > 0.0d ? 1 : -1;
            Double.isNaN(d7);
            double d8 = (int) (d6 + d7);
            double d9 = -d(d8, d4);
            Double.isNaN(latitude);
            double d10 = d9 + latitude;
            double d11 = latitude > 0.0d ? 1 : -1;
            Double.isNaN(d11);
            Double.isNaN(d8);
            double d12 = d8 / 100000.0d;
            double d13 = (int) (d10 + d11);
            Double.isNaN(d13);
            return a(context, new DPoint(d13 / 100000.0d, d12));
        } catch (Throwable th) {
            asj.b(th, "OffsetUtil", "marbar2G");
            return dPoint;
        }
    }

    private static double c(double d) {
        return Math.cos(d * 3000.0d * (b / 180.0d)) * 3.0E-6d;
    }

    private static double c(double d, double d2) {
        return (Math.cos(d2 / 100000.0d) * (d / 18000.0d)) + (Math.sin(d / 100000.0d) * (d2 / 9000.0d));
    }

    public static DPoint c(DPoint dPoint) {
        if (dPoint != null) {
            double d = 0.006401062d;
            double d2 = 0.0060424805d;
            DPoint dPoint2 = null;
            for (int i = 0; i < 2; i++) {
                try {
                    double longitude = dPoint.getLongitude();
                    double latitude = dPoint.getLatitude();
                    dPoint2 = new DPoint();
                    double d3 = longitude - d;
                    double d4 = latitude - d2;
                    DPoint dPoint3 = new DPoint();
                    double d5 = (d3 * d3) + (d4 * d4);
                    double cos = (Math.cos(c(d3) + Math.atan2(d4, d3)) * (b(d4) + Math.sqrt(d5))) + 0.0065d;
                    double sin = (Math.sin(c(d3) + Math.atan2(d4, d3)) * (b(d4) + Math.sqrt(d5))) + 0.006d;
                    dPoint3.setLongitude(d(cos, 8));
                    dPoint3.setLatitude(d(sin, 8));
                    dPoint2.setLongitude(d((longitude + d3) - dPoint3.getLongitude(), 8));
                    dPoint2.setLatitude(d((latitude + d4) - dPoint3.getLatitude(), 8));
                    d = dPoint.getLongitude() - dPoint2.getLongitude();
                    d2 = dPoint.getLatitude() - dPoint2.getLatitude();
                } catch (Throwable th) {
                    asj.b(th, "OffsetUtil", "B2G");
                }
            }
            return dPoint2;
        }
        return dPoint;
    }

    private static double d(double d, double d2) {
        return (Math.sin(d2 / 100000.0d) * (d / 18000.0d)) + (Math.cos(d / 100000.0d) * (d2 / 9000.0d));
    }

    private static double d(double d, int i) {
        return new BigDecimal(d).setScale(8, 4).doubleValue();
    }
}
