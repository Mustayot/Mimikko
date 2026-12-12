package com.android.launcher3.util;

import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.UserHandle;
import com.android.launcher3.al;
import com.android.launcher3.bf;

/* compiled from: ContentWriter.java */
/* loaded from: classes.dex */
public class d {
    private a alQ;
    private final Context mContext;
    private Bitmap mIcon;
    private final ContentValues rb;
    private UserHandle xA;

    public d(Context context, a aVar) {
        this(context);
        this.alQ = aVar;
    }

    public d(Context context) {
        this(new ContentValues(), context);
    }

    public d(ContentValues contentValues, Context context) {
        this.rb = contentValues;
        this.mContext = context;
    }

    public d a(String str, Integer num) {
        this.rb.put(str, num);
        return this;
    }

    public d a(String str, Long l) {
        this.rb.put(str, l);
        return this;
    }

    public d y(String str, String str2) {
        this.rb.put(str, str2);
        return this;
    }

    public d b(String str, CharSequence charSequence) {
        this.rb.put(str, charSequence == null ? null : charSequence.toString());
        return this;
    }

    public d a(String str, Intent intent) {
        this.rb.put(str, intent == null ? null : intent.toUri(0));
        return this;
    }

    public d b(Bitmap bitmap, UserHandle userHandle) {
        this.mIcon = bitmap;
        this.xA = userHandle;
        return this;
    }

    public d i(String str, UserHandle userHandle) {
        return a(str, Long.valueOf(com.android.launcher3.compat.s.ap(this.mContext).getSerialNumberForUser(userHandle)));
    }

    public ContentValues aO(Context context) {
        v.tb();
        if (this.mIcon != null && !com.android.launcher3.ad.T(context).kw().a(this.mIcon, this.xA)) {
            this.rb.put(al.b.ICON, bf.i(this.mIcon));
            this.mIcon = null;
        }
        return this.rb;
    }

    public int commit() {
        if (this.alQ != null) {
            return this.mContext.getContentResolver().update(this.alQ.mUri, aO(this.mContext), this.alQ.alR, this.alQ.mSelectionArgs);
        }
        return 0;
    }

    /* compiled from: ContentWriter.java */
    public static final class a {
        String alR;
        String[] mSelectionArgs;
        final Uri mUri = al.d.CONTENT_URI;

        public a(String str, String[] strArr) {
            this.alR = str;
            this.mSelectionArgs = strArr;
        }
    }
}
