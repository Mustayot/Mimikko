/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sq
 * 原始类名 : PropertyBoxParserImpl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.util.Enumeration;
import java.util.Properties;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/* compiled from: PropertyBoxParserImpl.java */
/* loaded from: classes.dex */
public class PropertyBoxParserImpl extends AbstractBoxParser {
    static String[] EMPTY_STRING_ARRAY = new String[0];
    Properties aKh;
    Pattern aKi = Pattern.compile("(.*)\\((.*?)\\)");
    StringBuilder aKj = new StringBuilder();
    String aKk;
    String[] aKl;

    public sq(String... strArr) {
        InputStream resourceAsStream = getClass().getResourceAsStream("/isoparser-default.properties");
        try {
            this.aKh = new Properties();
            try {
                this.aKh.load(resourceAsStream);
                ClassLoader contextClassLoader = Thread.currentThread().getContextClassLoader();
                Enumeration<URL> resources = (contextClassLoader == null ? ClassLoader.getSystemClassLoader() : contextClassLoader).getResources("isoparser-custom.properties");
                while (resources.hasMoreElements()) {
                    InputStream openStream = resources.nextElement().openStream();
                    try {
                        this.aKh.load(openStream);
                        openStream.close();
                    } catch (Throwable th) {
                        openStream.close();
                        throw th;
                    }
                }
                for (String str : strArr) {
                    this.aKh.load(getClass().getResourceAsStream(str));
                }
                try {
                    resourceAsStream.close();
                } catch (IOException e) {
                    e.printStackTrace();
                }
            } catch (IOException e2) {
                throw new RuntimeException(e2);
            }
        } catch (Throwable th2) {
            try {
                resourceAsStream.close();
            } catch (IOException e3) {
                e3.printStackTrace();
            }
            throw th2;
        }
    }

    public sq(Properties properties) {
        this.aKh = properties;
    }

    @Override // def.sg
    public sv c(String str, byte[] bArr, String str2) {
        d(str, bArr, str2);
        try {
            Class<?> cls = Class.forName(this.aKk);
            if (this.aKl.length > 0) {
                Class<?>[] clsArr = new Class[this.aKl.length];
                Object[] objArr = new Object[this.aKl.length];
                for (int i = 0; i < this.aKl.length; i++) {
                    if ("userType".equals(this.aKl[i])) {
                        objArr[i] = bArr;
                        clsArr[i] = byte[].class;
                    } else if ("type".equals(this.aKl[i])) {
                        objArr[i] = str;
                        clsArr[i] = String.class;
                    } else if ("parent".equals(this.aKl[i])) {
                        objArr[i] = str2;
                        clsArr[i] = String.class;
                    } else {
                        throw new InternalError("No such param: " + this.aKl[i]);
                    }
                }
                return (sv) cls.getConstructor(clsArr).newInstance(objArr);
            }
            return (sv) cls.newInstance();
        } catch (ClassNotFoundException e) {
            throw new RuntimeException(e);
        } catch (IllegalAccessException e2) {
            throw new RuntimeException(e2);
        } catch (InstantiationException e3) {
            throw new RuntimeException(e3);
        } catch (NoSuchMethodException e4) {
            throw new RuntimeException(e4);
        } catch (InvocationTargetException e5) {
            throw new RuntimeException(e5);
        }
    }

    public void d(String str, byte[] bArr, String str2) {
        String property;
        if (bArr != null) {
            if (!vc.TYPE.equals(str)) {
                throw new RuntimeException("we have a userType but no uuid box type. Something's wrong");
            }
            property = this.aKh.getProperty("uuid[" + sk.z(bArr).toUpperCase() + "]");
            if (property == null) {
                property = this.aKh.getProperty(String.valueOf(str2) + "-uuid[" + sk.z(bArr).toUpperCase() + "]");
            }
            if (property == null) {
                property = this.aKh.getProperty(vc.TYPE);
            }
        } else {
            property = this.aKh.getProperty(str);
            if (property == null) {
                StringBuilder sb = this.aKj;
                sb.append(str2);
                sb.append('-');
                sb.append(str);
                String sb2 = sb.toString();
                this.aKj.setLength(0);
                property = this.aKh.getProperty(sb2);
            }
        }
        if (property == null) {
            property = this.aKh.getProperty("default");
        }
        if (property == null) {
            throw new RuntimeException("No box object found for " + str);
        }
        if (!property.endsWith(")")) {
            this.aKl = EMPTY_STRING_ARRAY;
            this.aKk = property;
            return;
        }
        Matcher matcher = this.aKi.matcher(property);
        if (!matcher.matches()) {
            throw new RuntimeException("Cannot work with that constructor: " + property);
        }
        this.aKk = matcher.group(1);
        if (matcher.group(2).length() == 0) {
            this.aKl = EMPTY_STRING_ARRAY;
        } else {
            this.aKl = matcher.group(2).length() > 0 ? matcher.group(2).split(",") : new String[0];
        }
    }
}
