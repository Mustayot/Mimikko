package com.amap.api.location;

import android.content.Context;
import def.asj;

/* loaded from: classes.dex */
public class CoordinateConverter {
    private Context a;
    private CoordType oT = null;
    private DPoint oU = null;
    private DPoint oV = null;

    public enum CoordType {
        BAIDU,
        MAPBAR,
        MAPABC,
        SOSOMAP,
        ALIYUN,
        GOOGLE,
        GPS
    }

    public CoordinateConverter(Context context) {
        this.a = context;
    }

    public synchronized CoordinateConverter a(CoordType coordType) {
        this.oT = coordType;
        return this;
    }

    public synchronized CoordinateConverter b(DPoint dPoint) throws Exception {
        if (dPoint == null) {
            throw new IllegalArgumentException("传入经纬度对象为空");
        }
        if (dPoint.getLongitude() > 180.0d || dPoint.getLongitude() < -180.0d) {
            throw new IllegalArgumentException("请传入合理经度");
        }
        if (dPoint.getLatitude() > 90.0d || dPoint.getLatitude() < -90.0d) {
            throw new IllegalArgumentException("请传入合理纬度");
        }
        this.oU = dPoint;
        return this;
    }

    public boolean b(double d, double d2) {
        return asj.i(d, d2);
    }

    public synchronized DPoint gD() throws Exception {
        DPoint c;
        if (this.oT == null) {
            throw new IllegalArgumentException("转换坐标类型不能为空");
        }
        if (this.oU == null) {
            throw new IllegalArgumentException("转换坐标源不能为空");
        }
        if (this.oU.getLongitude() > 180.0d || this.oU.getLongitude() < -180.0d) {
            throw new IllegalArgumentException("请传入合理经度");
        }
        if (this.oU.getLatitude() > 90.0d || this.oU.getLatitude() < -90.0d) {
            throw new IllegalArgumentException("请传入合理纬度");
        }
        switch (this.oT) {
            case BAIDU:
                c = e.c(this.oU);
                this.oV = c;
                break;
            case MAPBAR:
                c = e.b(this.a, this.oU);
                this.oV = c;
                break;
            case MAPABC:
            case SOSOMAP:
            case ALIYUN:
            case GOOGLE:
                c = this.oU;
                this.oV = c;
                break;
            case GPS:
                c = e.a(this.a, this.oU);
                this.oV = c;
                break;
        }
        return this.oV;
    }
}
