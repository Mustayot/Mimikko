package com.amap.api.fence;

import android.app.PendingIntent;
import com.amap.api.location.DPoint;
import java.util.List;

/* compiled from: GeoFenceManagerBase.java */
/* loaded from: classes.dex */
public interface c {
    void D(int i);

    void a(b bVar);

    PendingIntent ab(String str);

    void b(DPoint dPoint, float f, String str);

    void b(String str, String str2, DPoint dPoint, float f, int i, String str3);

    void b(String str, String str2, String str3, int i, String str4);

    void b(List<DPoint> list, String str);

    void fJ();

    void s(String str, String str2);
}
