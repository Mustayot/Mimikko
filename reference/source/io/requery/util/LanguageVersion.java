package io.requery.util;

import def.ed;

/* loaded from: classes2.dex */
public enum LanguageVersion {
    JAVA_1_5,
    JAVA_1_6,
    JAVA_1_7,
    JAVA_1_8,
    JAVA_1_9;

    private static LanguageVersion dLj;

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Removed duplicated region for block: B:13:0x00a1 A[Catch: SecurityException -> 0x00c2, TryCatch #0 {SecurityException -> 0x00c2, blocks: (B:3:0x004b, B:5:0x005b, B:8:0x009b, B:9:0x009e, B:10:0x00bf, B:13:0x00a1, B:15:0x00a6, B:17:0x00ab, B:19:0x00b0, B:21:0x00b5, B:23:0x00ba, B:25:0x005f, B:28:0x0068, B:31:0x0072, B:34:0x007c, B:37:0x0086, B:40:0x0090), top: B:2:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:15:0x00a6 A[Catch: SecurityException -> 0x00c2, TryCatch #0 {SecurityException -> 0x00c2, blocks: (B:3:0x004b, B:5:0x005b, B:8:0x009b, B:9:0x009e, B:10:0x00bf, B:13:0x00a1, B:15:0x00a6, B:17:0x00ab, B:19:0x00b0, B:21:0x00b5, B:23:0x00ba, B:25:0x005f, B:28:0x0068, B:31:0x0072, B:34:0x007c, B:37:0x0086, B:40:0x0090), top: B:2:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x00ab A[Catch: SecurityException -> 0x00c2, TryCatch #0 {SecurityException -> 0x00c2, blocks: (B:3:0x004b, B:5:0x005b, B:8:0x009b, B:9:0x009e, B:10:0x00bf, B:13:0x00a1, B:15:0x00a6, B:17:0x00ab, B:19:0x00b0, B:21:0x00b5, B:23:0x00ba, B:25:0x005f, B:28:0x0068, B:31:0x0072, B:34:0x007c, B:37:0x0086, B:40:0x0090), top: B:2:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00b0 A[Catch: SecurityException -> 0x00c2, TryCatch #0 {SecurityException -> 0x00c2, blocks: (B:3:0x004b, B:5:0x005b, B:8:0x009b, B:9:0x009e, B:10:0x00bf, B:13:0x00a1, B:15:0x00a6, B:17:0x00ab, B:19:0x00b0, B:21:0x00b5, B:23:0x00ba, B:25:0x005f, B:28:0x0068, B:31:0x0072, B:34:0x007c, B:37:0x0086, B:40:0x0090), top: B:2:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00b5 A[Catch: SecurityException -> 0x00c2, TryCatch #0 {SecurityException -> 0x00c2, blocks: (B:3:0x004b, B:5:0x005b, B:8:0x009b, B:9:0x009e, B:10:0x00bf, B:13:0x00a1, B:15:0x00a6, B:17:0x00ab, B:19:0x00b0, B:21:0x00b5, B:23:0x00ba, B:25:0x005f, B:28:0x0068, B:31:0x0072, B:34:0x007c, B:37:0x0086, B:40:0x0090), top: B:2:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00ba A[Catch: SecurityException -> 0x00c2, TryCatch #0 {SecurityException -> 0x00c2, blocks: (B:3:0x004b, B:5:0x005b, B:8:0x009b, B:9:0x009e, B:10:0x00bf, B:13:0x00a1, B:15:0x00a6, B:17:0x00ab, B:19:0x00b0, B:21:0x00b5, B:23:0x00ba, B:25:0x005f, B:28:0x0068, B:31:0x0072, B:34:0x007c, B:37:0x0086, B:40:0x0090), top: B:2:0x004b }] */
    /* JADX WARN: Removed duplicated region for block: B:9:0x009e A[Catch: SecurityException -> 0x00c2, TryCatch #0 {SecurityException -> 0x00c2, blocks: (B:3:0x004b, B:5:0x005b, B:8:0x009b, B:9:0x009e, B:10:0x00bf, B:13:0x00a1, B:15:0x00a6, B:17:0x00ab, B:19:0x00b0, B:21:0x00b5, B:23:0x00ba, B:25:0x005f, B:28:0x0068, B:31:0x0072, B:34:0x007c, B:37:0x0086, B:40:0x0090), top: B:2:0x004b }] */
    static {
        String property;
        int hashCode;
        char c = 5;
        try {
            property = System.getProperty("java.specification.version");
            hashCode = property.hashCode();
        } catch (SecurityException unused) {
            dLj = JAVA_1_7;
        }
        if (hashCode == 47611) {
            if (property.equals("0.9")) {
                c = 0;
                switch (c) {
                }
            }
            c = 65535;
            switch (c) {
            }
        }
        switch (hashCode) {
            case 48568:
                if (property.equals(ed.VERSION_NAME)) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case 48569:
                if (property.equals("1.6")) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 48570:
                if (property.equals("1.7")) {
                    c = 3;
                    break;
                }
                c = 65535;
                break;
            case 48571:
                if (property.equals(com.jungle.mediaplayer.a.VERSION_NAME)) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 48572:
                if (property.equals("1.9")) {
                    break;
                }
                c = 65535;
                break;
            default:
                c = 65535;
                break;
        }
        switch (c) {
            case 0:
                dLj = JAVA_1_7;
                break;
            case 1:
                dLj = JAVA_1_5;
                break;
            case 2:
                dLj = JAVA_1_6;
                break;
            case 3:
                dLj = JAVA_1_7;
                break;
            case 4:
                dLj = JAVA_1_8;
                break;
            case 5:
                dLj = JAVA_1_9;
                break;
            default:
                dLj = JAVA_1_8;
                break;
        }
    }

    public static LanguageVersion current() {
        return dLj;
    }

    public boolean atLeast(LanguageVersion languageVersion) {
        return ordinal() >= languageVersion.ordinal();
    }
}
