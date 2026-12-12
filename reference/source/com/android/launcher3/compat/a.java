package com.android.launcher3.compat;

import android.annotation.TargetApi;
import android.content.Context;
import android.icu.text.AlphabeticIndex;
import android.os.LocaleList;
import android.util.Log;
import com.android.launcher3.bf;
import def.zb;
import java.lang.reflect.Method;
import java.util.Locale;

/* compiled from: AlphabeticIndexCompat.java */
/* loaded from: classes.dex */
public class a {
    private static final String Sa = "#";
    private static final String TAG = "AlphabeticIndexCompat";
    private final c Sb;
    private final String Sc;

    /* JADX WARN: Removed duplicated region for block: B:11:0x0045  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x004a  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x0019 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:8:0x002a  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public a(Context context) {
        c cVar;
        try {
        } catch (Exception e) {
            Log.d(TAG, "Unable to load the system index", e);
        }
        if (bf.Js) {
            cVar = new b(context);
            if (cVar == null) {
                try {
                    cVar = new C0015a(context);
                } catch (Exception e2) {
                    Log.d(TAG, "Unable to load the system index", e2);
                }
            }
            this.Sb = cVar == null ? new c() : cVar;
            if (!bf.ai(context).getLanguage().equals(Locale.JAPANESE.getLanguage())) {
                this.Sc = "他";
                return;
            } else {
                this.Sc = "#";
                return;
            }
        }
        cVar = null;
        if (cVar == null) {
        }
        this.Sb = cVar == null ? new c() : cVar;
        if (!bf.ai(context).getLanguage().equals(Locale.JAPANESE.getLanguage())) {
        }
    }

    public String b(CharSequence charSequence, boolean z) {
        String aT;
        String b2 = bf.b(charSequence);
        if (b2.length() <= 0 || !zb.e(b2.charAt(0))) {
            aT = this.Sb.aT(this.Sb.aG(b2));
        } else {
            if (!z) {
                return "#";
            }
            aT = zb.C(charSequence.toString(), "").substring(0, 1);
        }
        if (!bf.b(aT).isEmpty() || b2.length() <= 0) {
            return aT.equals("…") ? "#" : aT;
        }
        int codePointAt = b2.codePointAt(0);
        return (!Character.isDigit(codePointAt) && Character.isLetter(codePointAt)) ? this.Sc : "#";
    }

    /* compiled from: AlphabeticIndexCompat.java */
    private static class c {
        private static final String Sh = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ-";
        private static final int Si = Sh.length() - 1;

        private c() {
        }

        protected int aG(String str) {
            if (str.isEmpty()) {
                return Si;
            }
            int indexOf = Sh.indexOf(str.substring(0, 1).toUpperCase());
            return indexOf != -1 ? indexOf : Si;
        }

        protected String aT(int i) {
            return Sh.substring(i, i + 1);
        }
    }

    /* compiled from: AlphabeticIndexCompat.java */
    /* renamed from: com.android.launcher3.compat.a$a, reason: collision with other inner class name */
    private static class C0015a extends c {
        private Object Sd;
        private Method Se;
        private Method Sf;

        public C0015a(Context context) throws Exception {
            super();
            Locale ai = bf.ai(context);
            Class<?> cls = Class.forName("libcore.icu.AlphabeticIndex");
            this.Se = cls.getDeclaredMethod("getBucketIndex", String.class);
            this.Sf = cls.getDeclaredMethod("getBucketLabel", Integer.TYPE);
            this.Sd = cls.getConstructor(Locale.class).newInstance(ai);
            if (ai.getLanguage().equals(Locale.ENGLISH.getLanguage())) {
                return;
            }
            cls.getDeclaredMethod("addLabels", Locale.class).invoke(this.Sd, Locale.ENGLISH);
        }

        @Override // com.android.launcher3.compat.a.c
        protected int aG(String str) {
            try {
                return ((Integer) this.Se.invoke(this.Sd, str)).intValue();
            } catch (Exception e) {
                e.printStackTrace();
                return super.aG(str);
            }
        }

        @Override // com.android.launcher3.compat.a.c
        protected String aT(int i) {
            try {
                return (String) this.Sf.invoke(this.Sd, Integer.valueOf(i));
            } catch (Exception e) {
                e.printStackTrace();
                return super.aT(i);
            }
        }
    }

    /* compiled from: AlphabeticIndexCompat.java */
    @TargetApi(24)
    private static class b extends c {
        private final AlphabeticIndex.ImmutableIndex Sg;

        public b(Context context) {
            super();
            LocaleList locales = context.getResources().getConfiguration().getLocales();
            int size = locales.size();
            AlphabeticIndex alphabeticIndex = new AlphabeticIndex(size == 0 ? Locale.ENGLISH : locales.get(0));
            for (int i = 1; i < size; i++) {
                alphabeticIndex.addLabels(locales.get(i));
            }
            alphabeticIndex.addLabels(Locale.ENGLISH);
            this.Sg = alphabeticIndex.buildImmutableIndex();
        }

        @Override // com.android.launcher3.compat.a.c
        protected int aG(String str) {
            return this.Sg.getBucketIndex(str);
        }

        @Override // com.android.launcher3.compat.a.c
        protected String aT(int i) {
            return this.Sg.getBucket(i).getLabel();
        }
    }
}
