package com.mimikko.mimikkoui.servant_library.utils;

import android.content.res.XmlResourceParser;
import android.support.annotation.NonNull;
import android.util.Log;
import android.util.Xml;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Stack;
import org.xmlpull.v1.XmlPullParser;

/* loaded from: classes2.dex */
public class PullXmlUtils<T> {
    private Class<T> bMb;
    private List<T> bMc;
    private String bMa = null;
    private Stack<Object> bMe = new Stack<>();
    private Map<Class<?>, Method[]> bMd = new HashMap();

    enum TypeEnum {
        BOOLEAN("boolean"),
        BYTE("Byte"),
        CHAR("char"),
        DOUBLE("double"),
        SHORT("short"),
        FLOAT("float"),
        INT("int"),
        LONG("long"),
        STRING("String"),
        EMPTY("Object");

        private String cls;

        TypeEnum(String str) {
            this.cls = str;
        }

        public static TypeEnum valueOfTE(String str) {
            for (TypeEnum typeEnum : values()) {
                if (typeEnum.getCls().equals(str)) {
                    return typeEnum;
                }
            }
            return EMPTY;
        }

        public String getCls() {
            return this.cls;
        }

        public void setCls(String str) {
            this.cls = str;
        }

        @Override // java.lang.Enum
        public String toString() {
            return this.cls;
        }
    }

    public PullXmlUtils(Class<T> cls) {
        this.bMb = cls;
        this.bMd.put(cls, cls.getDeclaredMethods());
    }

    public List<T> x(InputStream inputStream) throws Exception {
        XmlPullParser newPullParser = Xml.newPullParser();
        newPullParser.setInput(inputStream, "UTF-8");
        for (int eventType = newPullParser.getEventType(); eventType != 1; eventType = newPullParser.next()) {
            if (eventType == 0) {
                this.bMc = new ArrayList();
            } else {
                switch (eventType) {
                    case 2:
                        b(newPullParser);
                        break;
                    case 3:
                        eG(newPullParser.getName());
                        break;
                }
            }
        }
        return this.bMc;
    }

    @NonNull
    public List<T> d(XmlResourceParser xmlResourceParser) {
        try {
            int eventType = xmlResourceParser.getEventType();
            while (eventType != 1) {
                if (eventType == 0) {
                    this.bMc = new ArrayList();
                } else {
                    switch (eventType) {
                        case 2:
                            b(xmlResourceParser);
                            break;
                        case 3:
                            eG(xmlResourceParser.getName());
                            break;
                    }
                }
                eventType = xmlResourceParser.next();
            }
            return this.bMc;
        } catch (Exception unused) {
            return Collections.emptyList();
        }
    }

    private void eG(String str) {
        if (this.bMb.getSimpleName().equals(str)) {
            this.bMc.add(this.bMe.pop());
        } else if (!this.bMe.empty()) {
            try {
                if (this.bMe.peek().getClass().getSimpleName().equals(str)) {
                    i(this.bMe.peek(), str, this.bMe.pop());
                }
            } catch (Exception e) {
                Log.d("log", e.toString());
            }
        }
        this.bMa = null;
    }

    private void a(XmlPullParser xmlPullParser) {
        Map<Class<?>, Method[]> map;
        Object obj;
        if (this.bMa == null) {
            return;
        }
        if (this.bMe.empty()) {
            map = this.bMd;
            obj = this.bMb;
        } else {
            map = this.bMd;
            obj = this.bMe.peek().getClass();
        }
        for (Method method : map.get(obj)) {
            if (eH(this.bMa).equals(method.getName())) {
                try {
                    i(this.bMe.peek(), this.bMa, xmlPullParser.nextText());
                    return;
                } catch (Exception e) {
                    Log.d("log", e.toString());
                }
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void b(XmlPullParser xmlPullParser) throws Exception {
        String name = xmlPullParser.getName();
        Method a = a((Class<?>) (this.bMe.empty() ? this.bMb : this.bMe.peek().getClass()), name);
        try {
            if (a != null) {
                Class<?> cls = a.getParameterTypes()[0];
                if (TypeEnum.valueOfTE(cls.getSimpleName()) == TypeEnum.EMPTY) {
                    a(cls, xmlPullParser);
                }
            } else if (this.bMb.getSimpleName().equals(name)) {
                a((Class<?>) this.bMb, xmlPullParser);
            }
        } catch (Exception e) {
            Log.d("log", e.toString());
        }
        this.bMa = name;
        a(xmlPullParser);
    }

    private void a(Class<?> cls, XmlPullParser xmlPullParser) throws Exception {
        this.bMe.push(cls.newInstance());
        if (!this.bMd.containsKey(cls)) {
            this.bMd.put(cls, cls.getDeclaredMethods());
        }
        for (int i = 0; i < xmlPullParser.getAttributeCount(); i++) {
            i(this.bMe.peek(), xmlPullParser.getAttributeName(i), xmlPullParser.getAttributeValue(i));
        }
    }

    private Object c(Class<?> cls, Object obj) {
        TypeEnum valueOfTE = TypeEnum.valueOfTE(cls.getSimpleName());
        String obj2 = obj.toString();
        switch (valueOfTE) {
            case BOOLEAN:
                return Boolean.valueOf(obj2);
            case BYTE:
                return Byte.valueOf(obj2);
            case CHAR:
                return Character.valueOf(obj2.charAt(0));
            case DOUBLE:
                return Double.valueOf(obj2);
            case SHORT:
                return Short.valueOf(obj2);
            case FLOAT:
                return Float.valueOf(obj2);
            case INT:
                return Integer.valueOf(obj2);
            case LONG:
                return Long.valueOf(obj2);
            case STRING:
                return obj2;
            default:
                return obj;
        }
    }

    private String eH(String str) {
        StringBuilder sb = new StringBuilder(str);
        sb.setCharAt(0, Character.toUpperCase(sb.charAt(0)));
        sb.insert(0, "set");
        return sb.toString();
    }

    private void i(Object obj, String str, Object... objArr) throws Exception {
        Method a = a(obj.getClass(), str);
        a.invoke(obj, c(a.getParameterTypes()[0], objArr[0]));
    }

    private Method a(Class<?> cls, String str) {
        String eH = eH(str);
        for (Method method : this.bMd.get(cls)) {
            if (eH.equals(method.getName())) {
                return method;
            }
        }
        return null;
    }
}
