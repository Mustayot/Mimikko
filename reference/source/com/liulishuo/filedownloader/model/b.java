package com.liulishuo.filedownloader.model;

import def.amm;

/* compiled from: FileDownloadStatus.java */
/* loaded from: classes.dex */
public class b {
    public static final byte bAj = 10;
    public static final byte bAk = 11;
    public static final byte bAl = 1;
    public static final byte bAm = 6;
    public static final byte bAn = 2;
    public static final byte bAo = 3;
    public static final byte bAp = 4;
    public static final byte bAq = 5;
    public static final byte bAr = -1;
    public static final byte bAs = -2;
    public static final byte bAt = -3;
    public static final byte bAu = -4;
    public static final byte bAv = 0;

    public static boolean iG(int i) {
        return i < 0;
    }

    public static boolean iH(int i) {
        return i > 0;
    }

    public static boolean bd(int i, int i2) {
        if ((i != 3 && i != 5 && i == i2) || iG(i)) {
            return false;
        }
        if (i >= 1 && i <= 6 && i2 >= 10 && i2 <= 11) {
            return false;
        }
        switch (i) {
            case 1:
                if (i2 != 0) {
                }
                break;
            case 2:
                if (i2 != 6) {
                    switch (i2) {
                    }
                }
                break;
            case 3:
                if (i2 != 6) {
                    switch (i2) {
                    }
                }
                break;
            case 5:
                if (i2 == 1 || i2 == 6) {
                }
                break;
            case 6:
                switch (i2) {
                }
        }
        return false;
    }

    public static boolean be(int i, int i2) {
        if ((i != 3 && i != 5 && i == i2) || iG(i)) {
            return false;
        }
        if (i2 == -2 || i2 == -1) {
            return true;
        }
        switch (i) {
            case 0:
                if (i2 != 10) {
                }
                break;
            case 1:
                if (i2 != 6) {
                }
                break;
            case 2:
            case 3:
                if (i2 == -3 || i2 == 3 || i2 == 5) {
                }
                break;
            case 5:
            case 6:
                if (i2 == 2 || i2 == 5) {
                }
                break;
            case 10:
                if (i2 != 11) {
                }
                break;
            case 11:
                if (i2 != 1) {
                    switch (i2) {
                    }
                }
                break;
        }
        return false;
    }

    public static boolean k(amm ammVar) {
        return ammVar.RN() == 0 || ammVar.RN() == 3;
    }
}
