package com.amap.api.fence;

import android.app.PendingIntent;
import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import com.amap.api.location.DPoint;
import def.asf;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* loaded from: classes.dex */
public class GeoFence implements Parcelable {
    public static final Parcelable.Creator<GeoFence> CREATOR = new Parcelable.Creator<GeoFence>() { // from class: com.amap.api.fence.GeoFence.1
        @Override // android.os.Parcelable.Creator
        public final /* synthetic */ GeoFence createFromParcel(Parcel parcel) {
            return new GeoFence(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final /* bridge */ /* synthetic */ GeoFence[] newArray(int i) {
            return new GeoFence[i];
        }
    };
    public static final int ERROR_CODE_UNKNOWN = 8;
    public static final int STATUS_UNKNOWN = 0;
    public static final String nK = "fenceid";
    public static final String nL = "customId";
    public static final String nM = "event";
    public static final String nN = "fence";
    public static final int nO = 0;
    public static final int nP = 1;
    public static final int nQ = 4;
    public static final int nR = 7;
    public static final int nS = 16;
    public static final int nT = 1;
    public static final int nU = 2;
    public static final int nV = 3;
    public static final int nW = 4;
    public static final int nX = 0;
    public static final int nY = 1;
    public static final int nZ = 2;
    public static final int oa = 3;
    private String a;
    private String b;
    private String c;
    private int e;
    private List<DistrictItem> g;
    private List<List<DPoint>> h;
    private long j;
    private int k;
    private int o;
    private PendingIntent ob;
    private PoiItem oc;
    private float od;
    private float oe;
    private float of;
    private DPoint og;
    private long p;

    public GeoFence() {
        this.ob = null;
        this.e = 0;
        this.oc = null;
        this.g = null;
        this.od = 0.0f;
        this.j = -1L;
        this.k = 1;
        this.oe = 0.0f;
        this.of = 0.0f;
        this.og = null;
        this.o = 0;
        this.p = -1L;
    }

    protected GeoFence(Parcel parcel) {
        this.ob = null;
        this.e = 0;
        this.oc = null;
        this.g = null;
        this.od = 0.0f;
        this.j = -1L;
        this.k = 1;
        this.oe = 0.0f;
        this.of = 0.0f;
        this.og = null;
        this.o = 0;
        this.p = -1L;
        this.a = parcel.readString();
        this.b = parcel.readString();
        this.c = parcel.readString();
        this.ob = (PendingIntent) parcel.readParcelable(PendingIntent.class.getClassLoader());
        this.e = parcel.readInt();
        this.oc = (PoiItem) parcel.readParcelable(PoiItem.class.getClassLoader());
        this.g = parcel.createTypedArrayList(DistrictItem.CREATOR);
        this.od = parcel.readFloat();
        this.j = parcel.readLong();
        this.k = parcel.readInt();
        this.oe = parcel.readFloat();
        this.of = parcel.readFloat();
        this.og = (DPoint) parcel.readParcelable(DPoint.class.getClassLoader());
        this.o = parcel.readInt();
        this.p = parcel.readLong();
        int readInt = parcel.readInt();
        if (readInt != 0) {
            this.h = new ArrayList();
            for (int i = 0; i < readInt; i++) {
                this.h.add(parcel.createTypedArrayList(DPoint.CREATOR));
            }
        }
    }

    public void C(int i) {
        this.k = i;
    }

    public void Y(String str) {
        this.a = str;
    }

    public void Z(String str) {
        this.b = str;
    }

    public void a(PendingIntent pendingIntent) {
        this.ob = pendingIntent;
    }

    public void a(PoiItem poiItem) {
        this.oc = poiItem;
    }

    public void a(DPoint dPoint) {
        this.og = dPoint;
    }

    public void aa(String str) {
        this.c = str;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (!(obj instanceof GeoFence)) {
            return false;
        }
        GeoFence geoFence = (GeoFence) obj;
        if (TextUtils.isEmpty(this.b)) {
            if (!TextUtils.isEmpty(geoFence.b)) {
                return false;
            }
        } else if (!this.b.equals(geoFence.b)) {
            return false;
        }
        if (this.og == null) {
            if (geoFence.og != null) {
                return false;
            }
        } else if (!this.og.equals(geoFence.og)) {
            return false;
        }
        if (this.od != geoFence.od) {
            return false;
        }
        return this.h == null ? geoFence.h == null : this.h.equals(geoFence.h);
    }

    public PendingIntent fA() {
        return this.ob;
    }

    public PoiItem fB() {
        return this.oc;
    }

    public List<DistrictItem> fC() {
        return this.g;
    }

    public List<List<DPoint>> fD() {
        return this.h;
    }

    public int fE() {
        return this.k;
    }

    public long fF() {
        return this.p;
    }

    public DPoint fG() {
        return this.og;
    }

    public float fH() {
        return this.oe;
    }

    public float fI() {
        return this.of;
    }

    public String fx() {
        return this.a;
    }

    public String fy() {
        return this.b;
    }

    public String fz() {
        return this.c;
    }

    public long getExpiration() {
        return this.j;
    }

    public float getRadius() {
        return this.od;
    }

    public int getStatus() {
        return this.o;
    }

    public int getType() {
        return this.e;
    }

    public void h(List<DistrictItem> list) {
        this.g = list;
    }

    public int hashCode() {
        return this.b.hashCode() + this.h.hashCode() + this.og.hashCode() + ((int) (this.od * 100.0f));
    }

    public void i(List<List<DPoint>> list) {
        this.h = list;
    }

    public void j(float f) {
        this.oe = f;
    }

    public void k(float f) {
        this.of = f;
    }

    public void l(long j) {
        this.p = j;
    }

    public void setExpiration(long j) {
        this.j = j < 0 ? -1L : j + asf.b();
    }

    public void setRadius(float f) {
        this.od = f;
    }

    public void setStatus(int i) {
        this.o = i;
    }

    public void setType(int i) {
        this.e = i;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i) {
        parcel.writeString(this.a);
        parcel.writeString(this.b);
        parcel.writeString(this.c);
        parcel.writeParcelable(this.ob, i);
        parcel.writeInt(this.e);
        parcel.writeParcelable(this.oc, i);
        parcel.writeTypedList(this.g);
        parcel.writeFloat(this.od);
        parcel.writeLong(this.j);
        parcel.writeInt(this.k);
        parcel.writeFloat(this.oe);
        parcel.writeFloat(this.of);
        parcel.writeParcelable(this.og, i);
        parcel.writeInt(this.o);
        parcel.writeLong(this.p);
        if (this.h == null || this.h.isEmpty()) {
            return;
        }
        parcel.writeInt(this.h.size());
        Iterator<List<DPoint>> it = this.h.iterator();
        while (it.hasNext()) {
            parcel.writeTypedList(it.next());
        }
    }
}
