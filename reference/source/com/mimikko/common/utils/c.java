package com.mimikko.common.utils;

import android.content.Context;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import def.atp;
import java.io.BufferedReader;
import java.io.File;
import java.io.IOException;
import java.io.InputStreamReader;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: PhoneOsUtils.java */
/* loaded from: classes.dex */
public class c {
    private static final String TAG = "PhoneOsUtils";
    private static final c bLY = new c();
    private Map<String, String> bLZ;

    private c() {
    }

    public static final c XR() {
        return bLY;
    }

    private boolean isNull(String str) {
        return str == null || str.trim().length() <= 0;
    }

    public String cr(Context context) {
        String B = B(context, "ro.miui.ui.version.name");
        if (!isNull(B) && !B.equals(CommonNetImpl.FAIL)) {
            return "XiaoMi/MIUI/" + B;
        }
        String B2 = B(context, "ro.build.version.emui");
        if (!isNull(B2) && !B2.equals(CommonNetImpl.FAIL)) {
            return "HuaWei/EMOTION/" + B2;
        }
        String B3 = B(context, "ro.lenovo.series");
        if (isNull(B3) || B3.equals(CommonNetImpl.FAIL)) {
            String B4 = B(context, "ro.build.nubia.rom.name");
            if (!isNull(B4) && !B4.equals(CommonNetImpl.FAIL)) {
                return "Zte/NUBIA/" + B4 + "_" + B(context, "ro.build.nubia.rom.code");
            }
            String B5 = B(context, "ro.meizu.product.model");
            if (!isNull(B5) && !B5.equals(CommonNetImpl.FAIL)) {
                return "Meizu/FLYME/" + B(context, "ro.build.display.id");
            }
            String B6 = B(context, "ro.build.version.opporom");
            if (!isNull(B6) && !B6.equals(CommonNetImpl.FAIL)) {
                return "Oppo/COLOROS/" + B6;
            }
            String B7 = B(context, "ro.vivo.os.build.display.id");
            if (!isNull(B7) && !B7.equals(CommonNetImpl.FAIL)) {
                return "vivo/FUNTOUCH/" + B7;
            }
            String B8 = B(context, "ro.aa.romver");
            if (!isNull(B8) && !B8.equals(CommonNetImpl.FAIL)) {
                return "htc/" + B8 + atp.bKk + B(context, "ro.build.description");
            }
            String B9 = B(context, "ro.lewa.version");
            if (!isNull(B9) && !B9.equals(CommonNetImpl.FAIL)) {
                return "tcl/" + B9 + atp.bKk + B(context, "ro.build.display.id");
            }
            String B10 = B(context, "ro.gn.gnromvernumber");
            if (!isNull(B10) && !B10.equals(CommonNetImpl.FAIL)) {
                return "amigo/" + B10 + atp.bKk + B(context, "ro.build.display.id");
            }
            String B11 = B(context, "ro.rom.version");
            if (!isNull(B11) && !B11.equals(CommonNetImpl.FAIL)) {
                return "OnePlus/" + B11;
            }
            String B12 = B(context, "ro.build.tyd.kbstyle_version");
            if (isNull(B12) || B12.equals(CommonNetImpl.FAIL)) {
                return B(context, "ro.build.fingerprint") + atp.bKk + B(context, "ro.build.rom.id");
            }
            return "dido/" + B12;
        }
        return "Lenovo/VIBE/" + B(context, "ro.build.version.incremental");
    }

    private String B(Context context, String str) {
        if (str == null || str.trim().equals("")) {
            return "";
        }
        if (this.bLZ == null) {
            this.bLZ = new HashMap();
            ArrayList<String> C = C(context, "getprop");
            if (C != null && C.size() > 0) {
                Pattern compile = Pattern.compile("\\[(.+)\\]: \\[(.*)\\]");
                Iterator<String> it = C.iterator();
                while (it.hasNext()) {
                    Matcher matcher = compile.matcher(it.next());
                    if (matcher.find()) {
                        this.bLZ.put(matcher.group(1), matcher.group(2));
                    }
                }
            }
        }
        return this.bLZ.containsKey(str) ? this.bLZ.get(str) : CommonNetImpl.FAIL;
    }

    /* JADX WARN: Removed duplicated region for block: B:52:0x00bf A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:59:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:60:0x00b5 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public ArrayList<String> C(Context context, String str) {
        BufferedReader bufferedReader;
        BufferedReader bufferedReader2;
        ArrayList<String> arrayList = new ArrayList<>();
        BufferedReader bufferedReader3 = null;
        try {
            ArrayList arrayList2 = new ArrayList(Arrays.asList((new File("/system/bin/sh").exists() && new File("/system/bin/sh").canExecute()) ? "/system/bin/sh" : "sh", "-c"));
            arrayList2.add(str);
            Process exec = Runtime.getRuntime().exec((String[]) arrayList2.toArray(new String[3]));
            bufferedReader = new BufferedReader(new InputStreamReader(exec.getInputStream()));
            while (true) {
                try {
                    String readLine = bufferedReader.readLine();
                    if (readLine == null) {
                        break;
                    }
                    arrayList.add(readLine);
                } catch (Throwable th) {
                    th = th;
                    bufferedReader2 = null;
                    bufferedReader3 = bufferedReader;
                    if (bufferedReader3 != null) {
                    }
                    if (bufferedReader2 != null) {
                    }
                }
            }
            bufferedReader2 = new BufferedReader(new InputStreamReader(exec.getErrorStream()));
            while (true) {
                try {
                    try {
                        String readLine2 = bufferedReader2.readLine();
                        if (readLine2 != null) {
                            arrayList.add(readLine2);
                        } else {
                            try {
                                break;
                            } catch (IOException e) {
                                e.printStackTrace();
                            }
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        th.printStackTrace();
                        if (bufferedReader != null) {
                            try {
                                bufferedReader.close();
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                        }
                        if (bufferedReader2 != null) {
                            try {
                                bufferedReader2.close();
                            } catch (IOException e3) {
                                e3.printStackTrace();
                            }
                        }
                        return null;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    bufferedReader3 = bufferedReader;
                    if (bufferedReader3 != null) {
                        try {
                            bufferedReader3.close();
                        } catch (IOException e4) {
                            e4.printStackTrace();
                        }
                    }
                    if (bufferedReader2 != null) {
                        try {
                            bufferedReader2.close();
                            throw th;
                        } catch (IOException e5) {
                            e5.printStackTrace();
                            throw th;
                        }
                    }
                    throw th;
                }
            }
            bufferedReader.close();
            try {
                bufferedReader2.close();
            } catch (IOException e6) {
                e6.printStackTrace();
            }
            return arrayList;
        } catch (Throwable th4) {
            th = th4;
            bufferedReader = null;
            bufferedReader2 = null;
        }
    }
}
