package com.mimikko.mimikkoui.photo_process.durban;

import android.content.Context;
import java.util.Locale;

/* compiled from: DurbanConfig.java */
/* loaded from: classes2.dex */
public class b {
    private Locale mLocale;

    public static a fr(Context context) {
        return new a(context);
    }

    private b(a aVar) {
        this.mLocale = aVar.mLocale;
    }

    public Locale getLocale() {
        return this.mLocale;
    }

    /* compiled from: DurbanConfig.java */
    public static final class a {
        private Locale mLocale;

        private a(Context context) {
        }

        public a b(Locale locale) {
            this.mLocale = locale;
            return this;
        }

        public b arC() {
            return new b(this);
        }
    }
}
