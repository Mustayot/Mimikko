package com.mimikko.common.config.enums;

import android.support.annotation.NonNull;

/* loaded from: classes.dex */
public enum Language {
    CHINESE("zh-CN", "中文"),
    JAPANESE("ja-JP", "日本语");

    private String displayName;
    private String tag;

    public static Language from(String str) {
        for (Language language : values()) {
            if (language.getTag().equals(str)) {
                return language;
            }
        }
        return null;
    }

    Language(String str, String str2) {
        this.tag = str;
        this.displayName = str2;
    }

    public String getTag() {
        return this.tag;
    }

    public String getDisplayName() {
        return this.displayName;
    }

    public static int indexOf(@NonNull Language language) {
        Language[] values = values();
        int length = values.length;
        for (int i = 0; i < length; i++) {
            if (language == values[i]) {
                return i;
            }
        }
        return length;
    }
}
