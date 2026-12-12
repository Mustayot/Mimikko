package com.mimikko.mimikkoui.photo_process.album;

import android.content.Context;
import def.bci;
import java.util.Locale;

/* compiled from: AlbumConfig.java */
/* loaded from: classes2.dex */
public class c {
    private d cDH;
    private Locale mLocale;

    public static a fg(Context context) {
        return new a(context);
    }

    private c(a aVar) {
        d dVar;
        Locale locale;
        if (aVar.cDH == null) {
            dVar = bci.aqF();
        } else {
            dVar = aVar.cDH;
        }
        this.cDH = dVar;
        if (aVar.mLocale == null) {
            locale = Locale.getDefault();
        } else {
            locale = aVar.mLocale;
        }
        this.mLocale = locale;
    }

    public d apU() {
        return this.cDH;
    }

    public Locale getLocale() {
        return this.mLocale;
    }

    /* compiled from: AlbumConfig.java */
    public static final class a {
        private d cDH;
        private Locale mLocale;

        private a(Context context) {
        }

        public a a(d dVar) {
            this.cDH = dVar;
            return this;
        }

        public a a(Locale locale) {
            this.mLocale = locale;
            return this;
        }

        public c apV() {
            return new c(this);
        }
    }
}
