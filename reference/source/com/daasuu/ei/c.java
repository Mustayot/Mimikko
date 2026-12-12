package com.daasuu.ei;

import android.support.annotation.NonNull;

/* compiled from: EasingProvider.java */
/* loaded from: classes.dex */
class c {
    c() {
    }

    public static float a(@NonNull Ease ease, float f) {
        switch (ease) {
            case LINEAR:
                return f;
            case QUAD_IN:
                return a(f, 2.0d);
            case QUAD_OUT:
                return b(f, 2.0d);
            case QUAD_IN_OUT:
                return c(f, 2.0d);
            case CUBIC_IN:
                return a(f, 3.0d);
            case CUBIC_OUT:
                return b(f, 3.0d);
            case CUBIC_IN_OUT:
                return c(f, 3.0d);
            case QUART_IN:
                return a(f, 4.0d);
            case QUART_OUT:
                return b(f, 4.0d);
            case QUART_IN_OUT:
                return c(f, 4.0d);
            case QUINT_IN:
                return a(f, 5.0d);
            case QUINT_OUT:
                return b(f, 5.0d);
            case QUINT_IN_OUT:
                return c(f, 5.0d);
            case SINE_IN:
                double d = f;
                Double.isNaN(d);
                return (float) (1.0d - Math.cos((d * 3.141592653589793d) / 2.0d));
            case SINE_OUT:
                double d2 = f;
                Double.isNaN(d2);
                return (float) Math.sin((d2 * 3.141592653589793d) / 2.0d);
            case SINE_IN_OUT:
                double d3 = f;
                Double.isNaN(d3);
                return (float) ((Math.cos(d3 * 3.141592653589793d) - 1.0d) * (-0.5d));
            case BACK_IN:
                double d4 = f * f;
                double d5 = f;
                Double.isNaN(d5);
                Double.isNaN(d4);
                return (float) (d4 * ((d5 * 2.7d) - 1.7d));
            case BACK_OUT:
                float f2 = f - 1.0f;
                double d6 = f2 * f2;
                double d7 = f2;
                Double.isNaN(d7);
                Double.isNaN(d6);
                return (float) ((d6 * ((d7 * 2.7d) + 1.7d)) + 1.0d);
            case BACK_IN_OUT:
                return q(f, 1.7f);
            case CIRC_IN:
                return (float) (-(Math.sqrt(1.0f - (f * f)) - 1.0d));
            case CIRC_OUT:
                float f3 = f - 1.0f;
                return (float) Math.sqrt(1.0f - (f3 * f3));
            case CIRC_IN_OUT:
                float f4 = f * 2.0f;
                if (f4 < 1.0f) {
                    return (float) ((Math.sqrt(1.0f - (f4 * f4)) - 1.0d) * (-0.5d));
                }
                float f5 = f4 - 2.0f;
                return (float) ((Math.sqrt(1.0f - (f5 * f5)) + 1.0d) * 0.5d);
            case BOUNCE_IN:
                return aj(f);
            case BOUNCE_OUT:
                return ak(f);
            case BOUNCE_IN_OUT:
                if (f < 0.5f) {
                    return aj(f * 2.0f) * 0.5f;
                }
                return (ak((f * 2.0f) - 1.0f) * 0.5f) + 0.5f;
            case ELASTIC_IN:
                return a(f, 1.0d, 0.3d);
            case ELASTIC_OUT:
                return b(f, 1.0d, 0.3d);
            case ELASTIC_IN_OUT:
                return c(f, 1.0d, 0.45d);
            default:
                return f;
        }
    }

    private static float a(float f, double d) {
        return (float) Math.pow(f, d);
    }

    private static float b(float f, double d) {
        return (float) (1.0d - Math.pow(1.0f - f, d));
    }

    private static float c(float f, double d) {
        float f2 = f * 2.0f;
        if (f2 < 1.0f) {
            return (float) (Math.pow(f2, d) * 0.5d);
        }
        return (float) (1.0d - (Math.abs(Math.pow(2.0f - f2, d)) * 0.5d));
    }

    private static float q(float f, float f2) {
        double d = f2;
        Double.isNaN(d);
        float f3 = (float) (d * 1.525d);
        float f4 = f * 2.0f;
        if (f4 < 1.0f) {
            double d2 = f4 * f4 * (((1.0f + f3) * f4) - f3);
            Double.isNaN(d2);
            return (float) (d2 * 0.5d);
        }
        float f5 = f4 - 2.0f;
        double d3 = (f5 * f5 * (((1.0f + f3) * f5) + f3)) + 2.0f;
        Double.isNaN(d3);
        return (float) (d3 * 0.5d);
    }

    private static float aj(float f) {
        return 1.0f - ak(1.0f - f);
    }

    private static float ak(float f) {
        double d = f;
        if (d < 0.36363636363636365d) {
            Double.isNaN(d);
            Double.isNaN(d);
            return (float) (7.5625d * d * d);
        }
        if (d < 0.7272727272727273d) {
            Double.isNaN(d);
            double d2 = (float) (d - 0.5454545454545454d);
            Double.isNaN(d2);
            Double.isNaN(d2);
            return (float) ((7.5625d * d2 * d2) + 0.75d);
        }
        if (d < 0.9090909090909091d) {
            Double.isNaN(d);
            double d3 = (float) (d - 0.8181818181818182d);
            Double.isNaN(d3);
            Double.isNaN(d3);
            return (float) ((7.5625d * d3 * d3) + 0.9375d);
        }
        Double.isNaN(d);
        double d4 = (float) (d - 0.9545454545454546d);
        Double.isNaN(d4);
        Double.isNaN(d4);
        return (float) ((7.5625d * d4 * d4) + 0.984375d);
    }

    private static float a(float f, double d, double d2) {
        if (f == 0.0f || f == 1.0f) {
            return f;
        }
        double asin = (d2 / 6.283185307179586d) * Math.asin(1.0d / d);
        double pow = d * Math.pow(2.0d, 10.0f * r9);
        double d3 = f - 1.0f;
        Double.isNaN(d3);
        return (float) (-(pow * Math.sin(((d3 - asin) * 6.283185307179586d) / d2)));
    }

    private static float b(float f, double d, double d2) {
        if (f == 0.0f || f == 1.0f) {
            return f;
        }
        double asin = (d2 / 6.283185307179586d) * Math.asin(1.0d / d);
        double pow = d * Math.pow(2.0d, (-10.0f) * f);
        double d3 = f;
        Double.isNaN(d3);
        return (float) ((pow * Math.sin(((d3 - asin) * 6.283185307179586d) / d2)) + 1.0d);
    }

    private static float c(float f, double d, double d2) {
        double asin = (d2 / 6.283185307179586d) * Math.asin(1.0d / d);
        float f2 = f * 2.0f;
        if (f2 < 1.0f) {
            double pow = d * Math.pow(2.0d, 10.0f * r10);
            double d3 = f2 - 1.0f;
            Double.isNaN(d3);
            return (float) (pow * Math.sin(((d3 - asin) * 6.283185307179586d) / d2) * (-0.5d));
        }
        double pow2 = d * Math.pow(2.0d, (-10.0f) * r10);
        double d4 = f2 - 1.0f;
        Double.isNaN(d4);
        return (float) ((pow2 * Math.sin(((d4 - asin) * 6.283185307179586d) / d2) * 0.5d) + 1.0d);
    }
}
