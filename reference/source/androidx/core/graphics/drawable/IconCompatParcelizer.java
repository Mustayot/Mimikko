package androidx.core.graphics.drawable;

import android.content.res.ColorStateList;
import android.support.annotation.RestrictTo;
import android.support.v4.graphics.drawable.IconCompat;
import androidx.versionedparcelable.e;

@RestrictTo({RestrictTo.Scope.LIBRARY})
/* loaded from: classes.dex */
public class IconCompatParcelizer {
    public static IconCompat read(e eVar) {
        IconCompat iconCompat = new IconCompat();
        iconCompat.mType = eVar.readInt(iconCompat.mType, 1);
        iconCompat.mData = eVar.d(iconCompat.mData, 2);
        iconCompat.mParcelable = eVar.a((e) iconCompat.mParcelable, 3);
        iconCompat.mInt1 = eVar.readInt(iconCompat.mInt1, 4);
        iconCompat.mInt2 = eVar.readInt(iconCompat.mInt2, 5);
        iconCompat.mTintList = (ColorStateList) eVar.a((e) iconCompat.mTintList, 6);
        iconCompat.mTintModeStr = eVar.d(iconCompat.mTintModeStr, 7);
        iconCompat.onPostParceling();
        return iconCompat;
    }

    public static void write(IconCompat iconCompat, e eVar) {
        eVar.b(true, true);
        iconCompat.onPreParceling(eVar.am());
        eVar.c(iconCompat.mType, 1);
        eVar.c(iconCompat.mData, 2);
        eVar.writeParcelable(iconCompat.mParcelable, 3);
        eVar.c(iconCompat.mInt1, 4);
        eVar.c(iconCompat.mInt2, 5);
        eVar.writeParcelable(iconCompat.mTintList, 6);
        eVar.c(iconCompat.mTintModeStr, 7);
    }
}
