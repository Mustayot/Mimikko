/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azb
 * 原始类名 : MimikkoSpecWidgetsParser
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/azb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.res.Resources;
import android.text.TextUtils;
import com.android.launcher3.ba;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* compiled from: MimikkoSpecWidgetsParser.java */
/* loaded from: classes3.dex */
public class MimikkoSpecWidgetsParser {
    private static volatile azb ctf;

    private azb() {
    }

    public static azb amd() {
        if (ctf == null) {
            synchronized (azb.class) {
                if (ctf == null) {
                    ctf = new MimikkoSpecWidgetsParser();
                }
            }
        }
        return ctf;
    }

    public List<ayz> c(Resources resources) {
        return c(resources.getXml(ba.t.preview_plugin_configs));
    }

    public List<ayz> c(XmlPullParser xmlPullParser) {
        ArrayList arrayList = new ArrayList(4);
        try {
            int eventType = xmlPullParser.getEventType();
            while (eventType != 1) {
                if (eventType == 0) {
                    eventType = xmlPullParser.next();
                } else if (!xmlPullParser.getName().equals(aza.csS)) {
                    eventType = xmlPullParser.next();
                } else {
                    String attributeValue = xmlPullParser.getAttributeValue(null, "packagename");
                    String attributeValue2 = xmlPullParser.getAttributeValue(null, "title");
                    String attributeValue3 = xmlPullParser.getAttributeValue(null, aza.csW);
                    String attributeValue4 = xmlPullParser.getAttributeValue(null, aza.csX);
                    String attributeValue5 = xmlPullParser.getAttributeValue(null, aza.csY);
                    if (!TextUtils.isEmpty(attributeValue) && !TextUtils.isEmpty(attributeValue2) && !TextUtils.isEmpty(attributeValue3) && !TextUtils.isEmpty(attributeValue4)) {
                        int next = xmlPullParser.next();
                        ArrayList arrayList2 = new ArrayList(2);
                        while (next != 1 && xmlPullParser.getName().equals(aza.csR)) {
                            ComponentName d = d(xmlPullParser);
                            if (d != null) {
                                arrayList2.add(d);
                            }
                            next = xmlPullParser.next();
                        }
                        if (!arrayList2.isEmpty()) {
                            ayz ayzVar = new MimikkoPreviewAppWidgetGroupMetaData();
                            ayzVar.gy(attributeValue);
                            ayzVar.setTitle(attributeValue2);
                            ayzVar.dX(Boolean.parseBoolean(attributeValue3));
                            ayzVar.gB(attributeValue4);
                            ayzVar.gC(attributeValue5);
                            ayzVar.aN(arrayList2);
                            arrayList.add(ayzVar);
                        }
                        eventType = next;
                    }
                    eventType = xmlPullParser.next();
                }
            }
            return arrayList;
        } catch (IOException | XmlPullParserException e) {
            bjm.e(e.getMessage());
            return arrayList;
        }
    }

    private ComponentName d(XmlPullParser xmlPullParser) {
        String attributeValue = xmlPullParser.getAttributeValue(null, "packagename");
        String attributeValue2 = xmlPullParser.getAttributeValue(null, aza.csU);
        if (TextUtils.isEmpty(attributeValue) || TextUtils.isEmpty(attributeValue2)) {
            return null;
        }
        return new ComponentName(attributeValue, attributeValue2);
    }
}
