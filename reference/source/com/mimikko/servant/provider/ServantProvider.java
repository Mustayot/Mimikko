package com.mimikko.servant.provider;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.mimikko.mimikkoui.servant_library.utils.b;
import com.mimikko.mimikkoui.servant_library.utils.c;
import com.mimikko.servant.beans.ViewMatrix;
import com.mimikko.servant.models.ServantEntity;
import com.mimikko.servant.utils.g;
import def.bep;
import def.bgl;

/* loaded from: classes2.dex */
public class ServantProvider extends ContentProvider {
    private static final String TAG = "ServantProvider";
    private int dih = -1;

    @Override // android.content.ContentProvider
    public int delete(@NonNull Uri uri, @Nullable String str, @Nullable String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    @Nullable
    public String getType(@NonNull Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    @Nullable
    public Uri insert(@NonNull Uri uri, @Nullable ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    @Nullable
    public Cursor query(@NonNull Uri uri, @Nullable String[] strArr, @Nullable String str, @Nullable String[] strArr2, @Nullable String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(@NonNull Uri uri, @Nullable ContentValues contentValues, @Nullable String str, @Nullable String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        g.ck(getContext().getApplicationContext());
        return false;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    @Override // android.content.ContentProvider
    @Nullable
    public Bundle call(@NonNull String str, @Nullable String str2, @Nullable Bundle bundle) {
        char c;
        bgl.d(TAG, "call method=" + str + ", extras=" + bundle);
        switch (str.hashCode()) {
            case -1943191031:
                if (str.equals(c.cOC)) {
                    c = 1;
                    break;
                }
                c = 65535;
                break;
            case -1437750932:
                if (str.equals(c.cOB)) {
                    c = 0;
                    break;
                }
                c = 65535;
                break;
            case -1286884003:
                if (str.equals(c.cOH)) {
                    c = 5;
                    break;
                }
                c = 65535;
                break;
            case 172792892:
                if (str.equals(c.cOG)) {
                    c = 6;
                    break;
                }
                c = 65535;
                break;
            case 200044587:
                if (str.equals(c.cOF)) {
                    c = 4;
                    break;
                }
                c = 65535;
                break;
            case 793158450:
                if (str.equals(c.cOD)) {
                    c = 2;
                    break;
                }
                c = 65535;
                break;
            case 1857409753:
                if (str.equals(c.cOE)) {
                    c = 3;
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
                Bundle bundle2 = new Bundle();
                bundle2.putBoolean("value", g.azo() != null);
                return bundle2;
            case 1:
                Bundle bundle3 = new Bundle();
                bundle3.putString("value", b.fw(getContext()).getString(bep.cNe, bep.cNf));
                return bundle3;
            case 2:
                int i = bundle != null ? bundle.getInt("index") : 0;
                Bundle bundle4 = new Bundle();
                ServantEntity azo = g.azo();
                if (azo != null) {
                    ViewMatrix viewMatrix1 = i == 1 ? azo.getViewMatrix1() : azo.getViewMatrix();
                    bundle4.putFloatArray("value", viewMatrix1 != null ? viewMatrix1.getTr() : null);
                }
                return bundle4;
            case 3:
                if (bundle == null) {
                    bgl.e(TAG, "call null extras");
                    return null;
                }
                int i2 = bundle.getInt("index");
                float[] floatArray = bundle.getFloatArray("value");
                if (floatArray == null) {
                    floatArray = bep.cOs;
                }
                ServantEntity azo2 = g.azo();
                if (azo2 != null) {
                    ViewMatrix viewMatrix = new ViewMatrix(floatArray);
                    if (i2 == 1) {
                        azo2.setViewMatrix1(viewMatrix);
                    } else {
                        azo2.setViewMatrix(viewMatrix);
                    }
                    g.azp();
                    bgl.d(TAG, "call save servant ViewMatrix = " + viewMatrix);
                }
                return null;
            case 4:
                this.dih++;
                bgl.d(TAG, "call generate_view_id mMaxViewId=" + this.dih);
                Bundle bundle5 = new Bundle();
                bundle5.putInt("value", this.dih);
                return bundle5;
            case 5:
                if (bundle == null) {
                    bgl.e(TAG, "call null extras");
                    return null;
                }
                boolean z = bundle.getBoolean("value");
                Bundle bundle6 = new Bundle();
                bundle6.putBoolean("value", b.fw(getContext()).getBoolean(str2, z));
                return bundle6;
            case 6:
                if (bundle == null) {
                    bgl.e(TAG, "call null extras");
                    return null;
                }
                String string = bundle.getString("value");
                Bundle bundle7 = new Bundle();
                bundle7.putString("value", b.fw(getContext()).getString(str2, string));
                return bundle7;
            default:
                return super.call(str, str2, bundle);
        }
    }
}
