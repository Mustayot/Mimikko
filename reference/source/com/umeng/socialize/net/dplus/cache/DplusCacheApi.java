package com.umeng.socialize.net.dplus.cache;

import android.content.Context;
import android.os.Handler;
import android.os.HandlerThread;
import com.umeng.socialize.common.SocializeConstants;
import com.umeng.socialize.net.dplus.CommonNetImpl;
import com.umeng.socialize.net.dplus.db.DBConfig;
import com.umeng.socialize.net.dplus.db.DBManager;
import com.umeng.socialize.utils.ContextUtil;
import com.umeng.socialize.utils.SLog;
import com.umeng.socialize.utils.UmengText;
import java.io.File;
import java.util.ArrayList;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* loaded from: classes2.dex */
public class DplusCacheApi {
    private static final String a = "DplusCacheApi";
    private HandlerThread b;
    private Handler c;
    private final int d;
    private ArrayList<Integer> e;
    private ArrayList<Integer> f;
    private ArrayList<Integer> g;
    private ArrayList<Integer> h;
    private ArrayList<Integer> i;

    private static class SingletonHolder {
        private static final DplusCacheApi a = new DplusCacheApi();

        private SingletonHolder() {
        }
    }

    public static final DplusCacheApi getInstance() {
        return SingletonHolder.a;
    }

    private DplusCacheApi() {
        this.d = 1048576;
        this.e = new ArrayList<>();
        this.f = new ArrayList<>();
        this.g = new ArrayList<>();
        this.h = new ArrayList<>();
        this.i = new ArrayList<>();
        this.b = new HandlerThread(a, 10);
        this.b.start();
        this.c = new Handler(this.b.getLooper());
    }

    public void saveFile(final Context context, final JSONObject jSONObject, final int i, final DplusCacheListener dplusCacheListener) {
        this.c.post(new Runnable() { // from class: com.umeng.socialize.net.dplus.cache.DplusCacheApi.1
            @Override // java.lang.Runnable
            public void run() {
                switch (i) {
                    case SocializeConstants.DAU_EVENT /* 24577 */:
                        DBManager.get(context).insertDau(jSONObject);
                        break;
                    case SocializeConstants.SHARE_EVENT /* 24578 */:
                        DBManager.get(context).insertS_E(jSONObject);
                        break;
                    case SocializeConstants.AUTH_EVENT /* 24579 */:
                        DBManager.get(context).insertAuth(jSONObject);
                        break;
                    case SocializeConstants.GET_EVENT /* 24580 */:
                        DBManager.get(context).insertUserInfo(jSONObject);
                        break;
                    case SocializeConstants.SAVE_STATS_EVENT /* 24581 */:
                    case SocializeConstants.SEND_DAU_STATS_EVENT /* 24583 */:
                        DBManager.get(context).insertStats(jSONObject);
                        break;
                    case SocializeConstants.CHECK_STATS_EVENT /* 24582 */:
                    default:
                        DBManager.get(context).insertStats(jSONObject);
                        break;
                }
                dplusCacheListener.onResult(null);
            }
        });
    }

    /* JADX WARN: Removed duplicated region for block: B:47:0x0151  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public JSONObject readFileAsnc(Context context, int i) {
        JSONObject jSONObject;
        JSONArray select;
        JSONArray select2;
        double d;
        double checkFile;
        JSONArray jSONArray;
        JSONArray jSONArray2;
        JSONArray jSONArray3;
        JSONArray jSONArray4;
        JSONArray jSONArray5;
        JSONArray jSONArray6;
        double checkFile2 = checkFile();
        if (checkFile2 >= 5242880.0d) {
            DBManager.get(ContextUtil.getContext()).deleteTable("stats");
            return null;
        }
        boolean z = 1048576.0d <= checkFile2 + 24576.0d;
        JSONObject jSONObject2 = new JSONObject();
        try {
            new JSONObject();
            jSONObject = new JSONObject();
            select = DBManager.get(context).select("s_e", this.e, 1047552.0d, z);
            double length = select.toString().getBytes().length;
            Double.isNaN(length);
            double d2 = 1024.0d + length;
            JSONArray select3 = DBManager.get(context).select("auth", this.f, 1048576.0d - d2, z);
            double length2 = select3.toString().getBytes().length;
            Double.isNaN(length2);
            double d3 = d2 + length2;
            JSONArray select4 = DBManager.get(context).select("userinfo", this.g, 1048576.0d - d3, z);
            double length3 = select4.toString().getBytes().length;
            Double.isNaN(length3);
            double d4 = d3 + length3;
            select2 = DBManager.get(context).select("dau", this.h, 1048576.0d - d4, z);
            double length4 = select2.toString().getBytes().length;
            Double.isNaN(length4);
            d = d4 + length4;
            checkFile = checkFile();
            if (select2.length() != 0) {
                jSONObject.put("dau", select2);
            }
            if (select.length() != 0) {
                jSONObject.put("s_e", select);
            }
            if (select3.length() != 0) {
                jSONArray = select3;
                jSONObject.put("auth", jSONArray);
            } else {
                jSONArray = select3;
            }
            if (select4.length() != 0) {
                jSONArray2 = select4;
                jSONObject.put("userinfo", jSONArray2);
            } else {
                jSONArray2 = select4;
            }
            jSONArray3 = new JSONArray();
        } catch (JSONException e) {
            SLog.error(UmengText.CACHE.CACHEFILE, e);
        }
        if (checkFile < 524288.0d && i != 24583) {
            jSONArray4 = jSONArray;
            jSONArray5 = jSONArray2;
            jSONArray6 = select2;
            jSONObject2.put("share", jSONObject);
            if (select.length() == 0 && jSONArray4.length() == 0 && jSONArray5.length() == 0 && jSONArray6.length() == 0) {
                if (jSONArray3.length() == 0) {
                    jSONObject2 = null;
                }
            }
            if (jSONObject2 != null || jSONObject2.toString().getBytes().length <= 1048576.0d) {
                return jSONObject2;
            }
            return null;
        }
        double d5 = 1048576.0d - d;
        jSONArray4 = jSONArray;
        jSONArray5 = jSONArray2;
        jSONArray6 = select2;
        jSONArray3 = DBManager.get(context).select("stats", this.i, d5, z);
        if (jSONArray3.length() != 0) {
            jSONObject.put("stats", jSONArray3);
        }
        jSONObject2.put("share", jSONObject);
        if (select.length() == 0) {
            if (jSONArray3.length() == 0) {
            }
        }
        if (jSONObject2 != null) {
        }
        return jSONObject2;
    }

    public void readFile(final Context context, final int i, final DplusCacheListener dplusCacheListener) {
        this.c.post(new Runnable() { // from class: com.umeng.socialize.net.dplus.cache.DplusCacheApi.2
            /* JADX WARN: Removed duplicated region for block: B:47:0x016f  */
            @Override // java.lang.Runnable
            /*
                Code decompiled incorrectly, please refer to instructions dump.
            */
            public void run() {
                JSONObject jSONObject;
                JSONArray select;
                JSONArray select2;
                double d;
                double checkFile;
                JSONArray jSONArray;
                JSONArray jSONArray2;
                JSONArray jSONArray3;
                JSONArray jSONArray4;
                JSONArray jSONArray5;
                JSONArray jSONArray6;
                double checkFile2 = DplusCacheApi.checkFile();
                if (checkFile2 >= 5242880.0d) {
                    DBManager.get(ContextUtil.getContext()).deleteTable("stats");
                    return;
                }
                boolean z = 1048576.0d <= checkFile2 + 24576.0d;
                JSONObject jSONObject2 = new JSONObject();
                try {
                    new JSONObject();
                    jSONObject = new JSONObject();
                    select = DBManager.get(context).select("s_e", DplusCacheApi.this.e, 1047552.0d, z);
                    double length = select.toString().getBytes().length;
                    Double.isNaN(length);
                    double d2 = 1024.0d + length;
                    JSONArray select3 = DBManager.get(context).select("auth", DplusCacheApi.this.f, 1048576.0d - d2, z);
                    double length2 = select3.toString().getBytes().length;
                    Double.isNaN(length2);
                    double d3 = d2 + length2;
                    JSONArray select4 = DBManager.get(context).select("userinfo", DplusCacheApi.this.g, 1048576.0d - d3, z);
                    double length3 = select4.toString().getBytes().length;
                    Double.isNaN(length3);
                    double d4 = d3 + length3;
                    select2 = DBManager.get(context).select("dau", DplusCacheApi.this.h, 1048576.0d - d4, z);
                    double length4 = select2.toString().getBytes().length;
                    Double.isNaN(length4);
                    d = d4 + length4;
                    checkFile = DplusCacheApi.checkFile();
                    if (select2.length() != 0) {
                        jSONObject.put("dau", select2);
                    }
                    if (select.length() != 0) {
                        jSONObject.put("s_e", select);
                    }
                    if (select3.length() != 0) {
                        jSONArray = select3;
                        jSONObject.put("auth", jSONArray);
                    } else {
                        jSONArray = select3;
                    }
                    if (select4.length() != 0) {
                        jSONArray2 = select4;
                        jSONObject.put("userinfo", jSONArray2);
                    } else {
                        jSONArray2 = select4;
                    }
                    jSONArray3 = new JSONArray();
                } catch (JSONException e) {
                    SLog.error(UmengText.CACHE.CACHEFILE, e);
                }
                if (checkFile < 524288.0d && i != 24583) {
                    jSONArray4 = jSONArray;
                    jSONArray5 = jSONArray2;
                    jSONArray6 = select2;
                    jSONObject2.put("share", jSONObject);
                    if (select.length() == 0 && jSONArray4.length() == 0 && jSONArray5.length() == 0 && jSONArray6.length() == 0) {
                        if (jSONArray3.length() == 0) {
                            jSONObject2 = null;
                        }
                    }
                    if (jSONObject2 != null && jSONObject2.toString().getBytes().length > 1048576.0d) {
                        dplusCacheListener.onResult(null);
                    }
                    dplusCacheListener.onResult(jSONObject2);
                }
                double d5 = 1048576.0d - d;
                jSONArray4 = jSONArray;
                jSONArray5 = jSONArray2;
                jSONArray6 = select2;
                jSONArray3 = DBManager.get(context).select("stats", DplusCacheApi.this.i, d5, z);
                if (jSONArray3.length() != 0) {
                    jSONObject.put("stats", jSONArray3);
                }
                jSONObject2.put("share", jSONObject);
                if (select.length() == 0) {
                    if (jSONArray3.length() == 0) {
                    }
                }
                if (jSONObject2 != null) {
                    dplusCacheListener.onResult(null);
                }
                dplusCacheListener.onResult(jSONObject2);
            }
        });
    }

    private static JSONObject a() throws JSONException {
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("s_sdk_v", "6.9.2");
        jSONObject.put(CommonNetImpl.PCV, SocializeConstants.PROTOCOL_VERSON);
        return jSONObject;
    }

    public void deleteFile(final Context context) {
        this.c.post(new Runnable() { // from class: com.umeng.socialize.net.dplus.cache.DplusCacheApi.3
            @Override // java.lang.Runnable
            public void run() {
                if (DplusCacheApi.this.e.size() > 0) {
                    DBManager.get(context).delete(DplusCacheApi.this.e, "s_e");
                    DplusCacheApi.this.e.clear();
                }
                if (DplusCacheApi.this.f.size() > 0) {
                    DBManager.get(context).delete(DplusCacheApi.this.f, "auth");
                    DplusCacheApi.this.f.clear();
                }
                if (DplusCacheApi.this.h.size() > 0) {
                    DBManager.get(context).delete(DplusCacheApi.this.h, "dau");
                    DplusCacheApi.this.h.clear();
                }
                if (DplusCacheApi.this.g.size() > 0) {
                    DBManager.get(context).delete(DplusCacheApi.this.g, "userinfo");
                    DplusCacheApi.this.g.clear();
                }
                if (DplusCacheApi.this.i.size() > 0) {
                    DBManager.get(context).delete(DplusCacheApi.this.i, "stats");
                    DplusCacheApi.this.i.clear();
                }
            }
        });
    }

    public void deleteFileAsnc(Context context) {
        if (this.e.size() > 0) {
            DBManager.get(context).delete(this.e, "s_e");
            this.e.clear();
        }
        if (this.f.size() > 0) {
            DBManager.get(context).delete(this.f, "auth");
            this.f.clear();
        }
        if (this.h.size() > 0) {
            DBManager.get(context).delete(this.h, "dau");
            this.h.clear();
        }
        if (this.g.size() > 0) {
            DBManager.get(context).delete(this.g, "userinfo");
            this.g.clear();
        }
        if (this.i.size() > 0) {
            DBManager.get(context).delete(this.i, "stats");
            this.i.clear();
        }
    }

    public void deleteAllAsnc(Context context) {
        DBManager.get(ContextUtil.getContext()).deleteTable("stats");
    }

    public void deleteAll(Context context) {
        this.c.post(new Runnable() { // from class: com.umeng.socialize.net.dplus.cache.DplusCacheApi.4
            @Override // java.lang.Runnable
            public void run() {
                DBManager.get(ContextUtil.getContext()).deleteTable("stats");
            }
        });
    }

    public static double checkFile() {
        File dataFile = ContextUtil.getDataFile(DBConfig.DB_NAME);
        if (dataFile == null || !dataFile.exists()) {
            return 0.0d;
        }
        return dataFile.length();
    }
}
