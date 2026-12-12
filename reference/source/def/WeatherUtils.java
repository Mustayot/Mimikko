/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkm
 * 原始类名 : WeatherUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.TypedArray;
import android.content.res.XmlResourceParser;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.annotation.XmlRes;
import android.util.AttributeSet;
import android.util.SparseArray;
import android.util.TypedValue;
import android.util.Xml;
import com.mimikko.mimikkoui.weather_widget_feature.b;
import com.mimikko.mimikkoui.weather_widget_feature.beans.WeatherItem;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.xmlpull.v1.XmlPullParserException;

/* compiled from: WeatherUtils.java */
/* loaded from: classes3.dex */
public class WeatherUtils {
    private static final String TAG = "WeatherUtils";
    public static final String dbu = "#";
    private static SparseArray<String> dbv;
    private static Map<String, String> dbw;

    public static SharedPreferences getPrefs(Context context) {
        return context.getSharedPreferences("mimikko_city_weather_sp", 0);
    }

    public static boolean cI(long j) {
        Calendar calendar = Calendar.getInstance();
        Calendar calendar2 = Calendar.getInstance();
        calendar.setTimeInMillis(System.currentTimeMillis());
        calendar2.setTimeInMillis(j);
        int i = calendar.get(1);
        int i2 = calendar.get(2);
        int i3 = calendar.get(5);
        int i4 = calendar.get(1);
        int i5 = calendar2.get(2);
        int i6 = calendar2.get(5);
        bgl.d(TAG, " isCheckedBirthday todayYear = " + i + " todayMonth = " + i2 + " todayDay = " + i3 + " checkYear = " + i4 + " checkMonth=  " + i5 + " checkDay = " + i6);
        return i == i4 && i2 == i5 && i3 == i6;
    }

    @Nullable
    public static String O(@NonNull Context context, int i) {
        if (dbv == null) {
            dbv = gQ(context);
        }
        return dbv.get(i);
    }

    public static SparseArray<String> gQ(Context context) {
        SparseArray<String> sparseArray = new SparseArray<>();
        TypedArray obtainTypedArray = context.getResources().obtainTypedArray(b.c.weather_servant_action_map);
        int length = obtainTypedArray.length();
        TypedValue typedValue = new TypedValue();
        String str = null;
        for (int i = 0; i < length; i++) {
            obtainTypedArray.getValue(i, typedValue);
            if (typedValue.type == 3) {
                str = String.valueOf(typedValue.string);
            } else if (typedValue.type >= 16 && typedValue.type <= 31) {
                sparseArray.put(typedValue.data, str);
            }
        }
        obtainTypedArray.recycle();
        bgl.d(TAG, "loadActionWeatherMap mActionWeatherMap=" + dbv);
        return sparseArray;
    }

    public static String ai(@NonNull Context context, String str) {
        if (dbw == null) {
            dbw = new HashMap();
            bhr.ix("parseCity");
            try {
                XmlResourceParser xml = context.getResources().getXml(b.q.city_nicknames);
                Throwable th = null;
                try {
                    try {
                        AttributeSet asAttributeSet = Xml.asAttributeSet(xml);
                        int depth = xml.getDepth();
                        while (true) {
                            int next = xml.next();
                            if ((next != 3 || xml.getDepth() > depth) && next != 1) {
                                if (next == 2 && "WeatherCity".equals(xml.getName())) {
                                    TypedArray obtainStyledAttributes = context.obtainStyledAttributes(asAttributeSet, b.p.WeatherCity);
                                    dbw.put(obtainStyledAttributes.getString(b.p.WeatherCity_wc_name), obtainStyledAttributes.getString(b.p.WeatherCity_wc_displayName));
                                    obtainStyledAttributes.recycle();
                                }
                            }
                        }
                        if (xml != null) {
                            xml.close();
                        }
                        bhr.end("parseCity");
                    } catch (Throwable th2) {
                        th = th2;
                        throw th;
                    }
                } catch (Throwable th3) {
                    if (xml != null) {
                        if (th != null) {
                            try {
                                xml.close();
                            } catch (Throwable th4) {
                                th.addSuppressed(th4);
                            }
                        } else {
                            xml.close();
                        }
                    }
                    throw th3;
                }
            } catch (IOException | XmlPullParserException e) {
                throw new RuntimeException(e);
            }
        }
        return dbw.get(str) == null ? str : dbw.get(str);
    }

    public static List<WeatherItem> P(@NonNull Context context, @XmlRes int i) {
        ArrayList arrayList = new ArrayList();
        try {
            XmlResourceParser xml = context.getResources().getXml(i);
            Throwable th = null;
            try {
                AttributeSet asAttributeSet = Xml.asAttributeSet(xml);
                int depth = xml.getDepth();
                while (true) {
                    int next = xml.next();
                    if ((next != 3 || xml.getDepth() > depth) && next != 1) {
                        if (next == 2 && "WeatherItem".equals(xml.getName())) {
                            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(asAttributeSet, b.p.WeatherItem);
                            arrayList.add(new WeatherItem(obtainStyledAttributes.getInt(b.p.WeatherItem_wi_weather_id, -1), obtainStyledAttributes.getResourceId(b.p.WeatherItem_wi_weather_emoji, 0), obtainStyledAttributes.getResourceId(b.p.WeatherItem_wi_weather_icon, 0), obtainStyledAttributes.getResourceId(b.p.WeatherItem_wi_weather_icon_night, 0), obtainStyledAttributes.getResourceId(b.p.WeatherItem_wi_weather_bg, 0), obtainStyledAttributes.getResourceId(b.p.WeatherItem_wi_weather_bg_night, 0)));
                            obtainStyledAttributes.recycle();
                        }
                    }
                }
                if (xml != null) {
                    xml.close();
                }
                return arrayList;
            } catch (Throwable th2) {
                if (xml != null) {
                    if (0 != 0) {
                        try {
                            xml.close();
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                        }
                    } else {
                        xml.close();
                    }
                }
                throw th2;
            }
        } catch (IOException | XmlPullParserException e) {
            throw new RuntimeException(e);
        }
    }
}
