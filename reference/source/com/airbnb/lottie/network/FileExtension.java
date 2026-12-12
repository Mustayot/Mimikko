package com.airbnb.lottie.network;

import com.airbnb.lottie.e;

/* loaded from: classes.dex */
public enum FileExtension {
    Json(".json"),
    Zip(com.mimikko.servant.function.debug.a.dgs);

    public final String extension;

    FileExtension(String str) {
        this.extension = str;
    }

    public String tempExtension() {
        return ".temp" + this.extension;
    }

    @Override // java.lang.Enum
    public String toString() {
        return this.extension;
    }

    public static FileExtension forFile(String str) {
        for (FileExtension fileExtension : values()) {
            if (str.endsWith(fileExtension.extension)) {
                return fileExtension;
            }
        }
        e.warn("Unable to find correct extension for " + str);
        return Json;
    }
}
