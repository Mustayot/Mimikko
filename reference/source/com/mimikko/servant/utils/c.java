package com.mimikko.servant.utils;

import def.ati;
import def.bgw;
import java.io.File;

/* compiled from: FileHelper.java */
/* loaded from: classes2.dex */
public class c {
    public static final String djU = "mimikko";

    public static String ayJ() {
        return bgw.e(bgw.asm(), ati.bJz);
    }

    public static File ayK() {
        File file = new File(bgw.e(bgw.asm(), djU));
        if (!file.exists()) {
            file.mkdir();
        }
        return file;
    }
}
