/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.fj
 * 原始类名 : RouteMeta
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/fj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.alibaba.android.arouter.facade.enums.RouteType;
import java.util.Map;
import javax.lang.model.element.Element;

/* compiled from: RouteMeta.java */
/* loaded from: classes3.dex */
public class RouteMeta {
    private String group;
    private RouteType mJ;
    private Element mK;
    private Class<?> mL;
    private int mM;
    private Map<String, Integer> mN;
    private String path;
    private int priority;

    public fj() {
        this.priority = -1;
    }

    public static fj a(RouteType routeType, Class<?> cls, String str, String str2, int i, int i2) {
        return new RouteMeta(routeType, null, cls, str, str2, null, i, i2);
    }

    public static fj a(RouteType routeType, Class<?> cls, String str, String str2, Map<String, Integer> map, int i, int i2) {
        return new RouteMeta(routeType, null, cls, str, str2, map, i, i2);
    }

    public fj(ff ffVar, Class<?> cls, RouteType routeType) {
        this(routeType, null, cls, ffVar.path(), ffVar.group(), null, ffVar.eU(), ffVar.eV());
    }

    public fj(ff ffVar, Element element, RouteType routeType, Map<String, Integer> map) {
        this(routeType, element, null, ffVar.path(), ffVar.group(), map, ffVar.eU(), ffVar.eV());
    }

    public fj(RouteType routeType, Element element, Class<?> cls, String str, String str2, Map<String, Integer> map, int i, int i2) {
        this.priority = -1;
        this.mJ = routeType;
        this.mL = cls;
        this.mK = element;
        this.path = str;
        this.group = str2;
        this.mN = map;
        this.priority = i;
        this.mM = i2;
    }

    public Map<String, Integer> eW() {
        return this.mN;
    }

    public fj c(Map<String, Integer> map) {
        this.mN = map;
        return this;
    }

    public Element eX() {
        return this.mK;
    }

    public fj a(Element element) {
        this.mK = element;
        return this;
    }

    public RouteType eY() {
        return this.mJ;
    }

    public fj a(RouteType routeType) {
        this.mJ = routeType;
        return this;
    }

    public Class<?> eZ() {
        return this.mL;
    }

    public fj m(Class<?> cls) {
        this.mL = cls;
        return this;
    }

    public String getPath() {
        return this.path;
    }

    public fj N(String str) {
        this.path = str;
        return this;
    }

    public String getGroup() {
        return this.group;
    }

    public fj O(String str) {
        this.group = str;
        return this;
    }

    public int getPriority() {
        return this.priority;
    }

    public fj A(int i) {
        this.priority = i;
        return this;
    }

    public int fa() {
        return this.mM;
    }

    public fj B(int i) {
        this.mM = i;
        return this;
    }

    public String toString() {
        return "RouteMeta{type=" + this.mJ + ", rawType=" + this.mK + ", destination=" + this.mL + ", path='" + this.path + "', group='" + this.group + "', priority=" + this.priority + ", extra=" + this.mM + '}';
    }
}
